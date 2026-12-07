Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662755;
	b=zY6n2XUdqVoXaRoyn4M1vWm3swFnrEawArRqbFGEswqQR5d221TYfRJj4KeZwV8Gm51a
	 fttVfC6Yax6xXRsXGcnSl37ChQmz2RK5zRpENFegN5PO3F4W9QGlKqZzOLwa58T+QnOc4
	 X/ZSdHmFVULBqWjlW0u+Epiq4AbZ51m7QlmYGVgLr6UEaw0Vz9iTc3vblW1mocV9WzeOG
	 9Fcc4V+w9ZJTbhGG+JeMhKfmxnXDZq3vuAOjIX1SvlpcFTklaLJzeOZzs9j1X0pO159hH
	 3Q/gcfENPupikzj7peu5THaTBErX+Hj3hnNdEWKJuo0eic0vSUjWHxLljSwcd/dcjEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
	b=l3whwU7kMRk89r2QXB13BiOIHfVyFJ/y/cgUeVYr2NH83eaNS0KLvCJqzABGBn83eiQ8
	 59vUcRPUfwdCwtF/qPPmFeG0Uxyywz8qRtBpcnMcB+QC8qvrhCmcbdnLIPJ4+ZvRnkxYY
	 a970PwrXI5K0gVxqnkAawvrH6W0uShcD+Fi6mH+nFeTU6doaOawc/i9aH3Jr3OcyAOtpy
	 toKbhrQ150M96AtVIYuYgvNzdClYn4YNEx+/c8mk8mV62f733h5yfXPP6vKRGjSz8BzXc
	 ppxEB/v9hOz2dZqUQzgzhv64mUKS2rZsghvUJkodPLbEcUFqLsFy4XAX54LG5RdpCZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZuOtAiL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922C5606A322
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 16:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZuOtAiL
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ad3ef75223so4194161fa.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 08:59:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796662753; cv=none;
        d=google.com; s=arc-20260327;
        b=jSpa/5kAWtwmZKmlMqp5dbaq1fZz3yL36YwQDSEVZEhN5RVVAZJRHu4/WBPzbu0zWF
         YdpZM/qD/DEDUPR+GSsGLlYaIkEYBBsfwg/k+4DDAGRkG6nsYCvfwhATY72rFsOr4ur2
         LAZpx5AvJYST5usB+ELF09wQqoCJHiBTnbkp8iLx0QB64kzm86JSyhqz4HS+UrAPugCH
         s8JW5EuCGFKuWSvcetWHqSSaeq8Gs45cA6YEgCan6Gu8iN1It0G4UqY2L3wT3CowKrRN
         inRr953bh76viVP4PBjRIQ35GCoLvbU5vhuKfTDnXHKgvFeE9U5wuD82OY7IEUa5tyZX
         srrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        fh=2pwdYwa8sDSnuQkpwuKhvV3X7MheQw3hBOe03ciY1Mw=;
        b=QaMgpQLru9onkTKHrgB+8IBj+QBjVWosXR/5TZ2ojOisjLjgWQx0qvWr7N4Dh4y3Vt
         aHdMMos42chUpegAXOibB6WYtfNrPY5EH9Qpdex1gu73XyrXTBFMjCJbszB6jnloxWmH
         a+SyLfr1tc6QnAjSoVdtSAtBX0G4kIU+9ZiWwLpY+csSWKUGcXlRJQr4Cqyfck9zvWzo
         j/VDTLSga7kehaR4qQu3ZyyLIg8MzlK0/0OLfUkwxD3i/q0f52ZDtvYVyuu21rlRd4Jo
         j7zY8uAo9b6Prrt4r2nT10ubsOsXhkqpufLNXbMGnlEQr48Fu7TQKIP88IWp7OAnKkIm
         kWxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662753; x=1797267553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        b=AZuOtAiLTD84RvHGSoX1crgs6bMhJCp9lrSW3xNachVgG+3P+GMoW+qzw6xSLRUx3M
         a2Eb8di7vS6OxuTHr7xpdMYs7GhuJh5e/sA8omrN5ZO0xjYbTtE7I+URD6y9AdrhjFBO
         NlDaXPJy2HlwRZP2W1oG2cBEZSNUUwz+z7eq8iuTU5jokTveeHbqs0DBPvGawdCHzgbW
         65trmK5NhKoNYlOIzilnz7zQzsxBtLLb4l4zAbTQk/+b9C0ZWgpuGKagJFtwjHlUu3+W
         /3bkaOirYWyMyunN26pYCee5HQpjwDUe8iSjjH3HJckZ5DSMmyiCHIbfBG3A5J+dUV12
         4yPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662753; x=1797267553;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        b=oeTDoU0P52YomTWfjjVa54uYblw7euDqUxuQVRdoYxBAXYexvrUcUSVzY6QNhHhAqa
         zhFKUkIOeil2w8mNNcu3uL9b7ea0G/6e0ajACnCzNkVh7k3Ih3axcp7F0B72/sLIEvcT
         2B+tprIr6HwQufuf9gkxNPTDGctdxMKgxqOBp4mksIrn761B/iFGQTc+uIWVeu9rqYTt
         DU9S9N4odBcKQOTObt08UgGiC5xJicLjIlSio1fjQmB47mUko5ZqzxK+n7T6XCzndNjL
         KvjKXomi8PCX4TgWrWpkxpqrhJB6Rqe/ZGutw71U27Toqs6G/XZmG8YjhWiBkgZTlTyj
         KZhw==
X-Forwarded-Encrypted: i=1; AL+hErGZFI7d7PsK0vS9zCOBxFwZ/7Gas/TYpkoYtcUfjLacMlwSWnLQ925mG8gPNSB/CnXg+2HkIP0vvszpiDyi@vger.kernel.org
X-Gm-Message-State: AB4q+uE53nonqr3WHYk1FC+XZEB0J4PcU0ysTiBEc5l5XNn3KshGPL6W
	voQwLOsQ1LuNNx36Ln8dyNPJbzu76hIs3PV+sCxkf4vG2cCs9QTf2p9f65e3ILS5K02k+fdts70
	+iNi87FTHAMBwyldcsv1wGgET2qNgTds=
X-Gm-Gg: AZFdTZcWCwvZ7p2buzTFn2I1/1N7kcL3olgF4RIYu3LuGeqkzkNYzJMhfbzZGUclQuu
	Wcgxq32gXxbH21piDGzT7zt0y4evh6CfDb3zFj2O5f/GE0Uu2bUoc2/cEkAq3iFiQwKs646jNP2
	L2mtLEOYqYdIKR2PSGBcfP31M4jQXY+MNUMstPXET9Vs/rUO1q7eog1d3UQGyn737AJJUMche/T
	fP4VLiP3qLFefcAHefONXMe8VAPHJna59fbWcPu6Nolr7LFqf6ycegIv7ixQN90HScVBzvUBgMR
	Q6OXREvmg7BFwzDcIT6peU6FCVlIJ+zqm0uCMdVI/2Y1Tjvvrr84tQzYx2NbBNjewBWFkZ8P9Rc
	OMxXUkVJaHyhprzKt9ss9ARwRjTcpPGl/R5fWL3dXrs9mBcksstelzW7uDzI0Q12ysziWpyX1/F
	YcTS3A2SwzjHJp8ye0sUd+CYXC3oJydLrWsotq6irpslPQCA4c0q7mh2UlIaZFoxKYBcSDxMSgq
	QZ4RhI+OdCdVVawpKJFqCQV0A5YInTxNooheHlwchQMmsA+rpH2r8fndlBRKLqZh8jWvcUQfvXt
	kJnm6eQ/nuD5HAyvvg==
X-Received: by 2002:a05:6512:6203:b0:5c3:99e3:900c with SMTP id
 2adb3069b0e04-5c399e390ecmr1193676e87.3.1796662752652; Mon, 07 Dec 2026
 08:59:12 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org> <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
In-Reply-To: <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 17:59:01 +0100
X-Gm-Features: Aa3M54r-wdpvWN4lGpCsYi9dbxOzzEa4qcovoexXcq-JFCaFofej-_a7W2zYduY
Message-ID: <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Daniel Gomez <da.gomez@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:33=E2=80=AFAM Daniel Gomez <da.gomez@kernel.org> =
wrote:
>
> Would you mind picking this up for the next merge window? It has been in
> next for over a month with just minor conflicts with other trees.

Perhaps Matthew does (which I think would be ideal), since there is
still more than a week until the merge window.

So I will wait and put it on top of everything else I will send if
Matthew hasn't picked it up.

Cheers,
Miguel
