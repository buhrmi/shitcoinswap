<script>
  import "./default.css"
  const {
    children
  } = $props()
</script>

<svelte:head>
  <title>Shitcoin Swap</title>
</svelte:head>

<header>
  <img src="~/assets/icon.png" alt="Sup" class="h-16" />
  <img src="~/assets/shitcoinswap.svg" alt="Sup" class="h-12" />
</header>

<main class="">
  {@render children()}
</main>

<footer>
  <section>
    <h4>Follow us</h4>     
    <ul class="flex gap-2">
      <li>
        <a href="https://x.com/shitcoinswap" target="_blank" class="p-2 rounded hover:bg-gray-700">
          <div class="i-arcticons:x-twitter"></div>
        </a>
      </li>
      <li>
        <a href="https://youtube.com/@shitcoinswap" target="_blank" class="p-2 rounded hover:bg-gray-700">
          <div class="i-arcticons:youtube"></div>
        </a>
      </li>
    </ul>
  </section>
</footer>

<style>
  header {
    padding: 1rem;
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 0.5rem;
  }
  footer {
    text-align: center;
    margin-top: 2rem;
  }
</style>