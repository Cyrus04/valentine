const yes = document.getElementById('yes');
const no = document.getElementById('no');
const response = document.getElementById('response');
const heart = document.querySelector('.heart');

yes.addEventListener('click', ()=>{
  response.textContent = 'Yes! 💖 I love you.';
  celebrate();
  yes.disabled = true;
  no.disabled = true;
});

// Playful "avoid" behavior for the no button
no.addEventListener('mouseenter', ()=>{
  const card = document.querySelector('.card');
  const rect = card.getBoundingClientRect();
  const maxX = Math.max(0, rect.width - no.offsetWidth - 20);
  const maxY = Math.max(0, rect.height - no.offsetHeight - 20);
  const x = Math.floor(Math.random() * maxX);
  const y = Math.floor(Math.random() * maxY);
  no.style.transform = `translate(${x}px, ${y}px)`;
});

// Simple confetti using small divs
function celebrate(){
  const container = document.createElement('div');
  container.className = 'confetti';
  document.body.appendChild(container);
  const colors = ['#ff5d8f','#ffc0cb','#ff9aa2','#ffd3b6','#e83e8c'];
  for(let i=0;i<40;i++){
    const el = document.createElement('div');
    el.style.position = 'absolute';
    el.style.width = '10px';
    el.style.height = '6px';
    el.style.background = colors[Math.floor(Math.random()*colors.length)];
    el.style.left = Math.random()*100 + '%';
    el.style.top = Math.random()*20 + '%';
    el.style.opacity = Math.random()+0.3;
    el.style.transform = `translateY(${Math.random()*300+100}px) rotate(${Math.random()*360}deg)`;
    el.style.borderRadius = '3px';
    el.style.transition = 'transform 1.6s ease-out, opacity 1.6s linear';
    container.appendChild(el);
    // trigger: move down
    requestAnimationFrame(()=>{
      el.style.transform = `translateY(${400 + Math.random()*200}px) rotate(${Math.random()*720}deg)`;
      el.style.opacity = '0';
    });
  }
  heart.animate([
    { transform: 'scale(1) rotate(0deg)' },
    { transform: 'scale(1.6) rotate(15deg)' },
    { transform: 'scale(1) rotate(0deg)' }
  ],{ duration: 900 });
  setTimeout(()=>container.remove(),1800);
}
