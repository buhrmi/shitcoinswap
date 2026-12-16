<script>
  import "./default.css"
  const {
    children
  } = $props()
</script>

<svelte:head>
  <title>Shitcoin Swap is a trading platform for blockchain-tracked startup equity</title>
</svelte:head>

<header>
  <img src="~/assets/icon.png" alt="Sup" class="h-16" />
  <img src="~/assets/shitcoinswap.svg" alt="Sup" class="h-12" />
</header>

<main class="">
  {@render children()}
</main>

<footer>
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