import { Component } from '@angular/core';

@Component({
  selector: 'app-hero',
  templateUrl: './hero.component.html',
  styleUrls: ['./hero.component.css'],
  standalone: false
})
export class HeroComponent {
  prompt: string = '';

  sendPrompt() {
    if (this.prompt && this.prompt.trim()) {
      alert(`Prompt submitted: ${this.prompt}\n(Backend integration pending)`);
      this.prompt = '';
    }
  }
}
