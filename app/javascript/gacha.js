//トップページでは ヘッダーとフッターを非表示
if (window.location.pathname === '/') {
    document.querySelector('header').style.display = 'none';
    document.querySelector('footer').style.display = 'none';
}

//トップページ
if (window.location.pathname == '/'){
  // Wrap everything in DOMContentLoaded to ensure DOM is fully loaded
  document.addEventListener('DOMContentLoaded', function() {
    // DOM Elements
    const topGachaButton = document.getElementById('top-gacha-button');

    // Event Listener
    topGachaButton.addEventListener('click', switchToGachaIndex);

    // switch to Index page
    function switchToGachaIndex(){
      window.location.href = '/gacha/index';
    }
  });
}


//ガチャページ
if (window.location.pathname == '/gacha/index'){
  // Wrap everything in DOMContentLoaded to ensure DOM is fully loaded
  document.addEventListener('DOMContentLoaded', function() {
    // DOM Elements
  const gachaButton = document.getElementById('gacha-button');
  const gachaImage = document.getElementById('gacha-image');
  const loading = document.getElementById('loading');
  const counter = document.getElementById('counter');
  const resetButton = document.getElementById('reset-button');
  const headerTitle = document.getElementById('header-title')

  /**
   * When the gacha page is loaded - add +1 to the count
   */
  window.onload = function() {
      counter.innerHTML = parseInt(counter.innerHTML) + 1;
      populateStorage();
  };
  

  // Safety check - ensure all elements exist
    
    if (!gachaButton || !gachaImage || !counter || !resetButton) {
      console.error('Required DOM elements not found');
      return;
    }


  // Initialize counter from localStorage
  initializeCounter();

  // Event Listeners
  headerTitle.addEventListener('click', switchToTop);
  gachaButton.addEventListener('click', handleGachaClick);
  resetButton.addEventListener('click', handleReset);

  /**
   * Initialize the counter display from localStorage
   */
  function initializeCounter() {
    if (!localStorage.getItem('counter')) {
      populateStorage();
    } else {
      setCounterDisplay();
    }
  }

  /**
   * Save counter to localStorage and update display
   */
  function populateStorage() {
    localStorage.setItem('counter', counter.innerHTML);
    setCounterDisplay();
  }

  /**
   * Update counter display from localStorage
   */
  function setCounterDisplay() {
    counter.innerHTML = localStorage.getItem('counter') || '0';
  }

  /**
   * Handle gacha button click - load and display new image
   */
  function handleGachaClick() {
    loading.style.display = 'flex';
    gachaButton.disabled = true;

    const timestamp = new Date().getTime();
    const newImageUrl = `https://picsum.photos/800/500?random=${timestamp}`;

    // Pre-load image to avoid blank display
    const tempImage = new Image();

    tempImage.onload = function() {
      gachaImage.src = newImageUrl;
      loading.style.display = 'none';
      gachaButton.disabled = false;

      // Update counter
      counter.innerHTML = parseInt(counter.innerHTML) + 1;
      populateStorage();
    };

    tempImage.onerror = function() {
      loading.style.display = 'none';
      gachaButton.disabled = false;
      console.error('Failed to load image');
    };

    tempImage.src = newImageUrl;
  }

  /**
   * Handle reset button click - reset counter
   */
  function handleReset() {
    localStorage.setItem('counter', '0');
    setCounterDisplay();
  }

  // switch to Top page
  function switchToTop(){
    window.location.href = '/';
  }

});
}