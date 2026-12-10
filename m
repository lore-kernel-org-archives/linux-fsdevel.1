Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919235;
	b=zRlL2AB0FmVWWjQD2GyznRwnfd8LjvojHyrcIzVQnIu/GBj5qRLotq3qPhyISLZkLntU
	 jM09VjcaJN3w/bGUZkafDpblAbd1L0UFr14dH/Qq8PAtq+WkCarQu08+AnNEH/3BK1VQ8
	 37wJJNseowIF+OIN5PkkwRGullFE5YBBS8PZcPcg4cmi0nQ/FTU2+C2MGU1QcsCAezxNW
	 BpM5if+9oL8pTUdj+94yYHsCMzMf05n22/LiirgmRWPRfgosFaMerN+00b1JtZRw7oJjb
	 s+Zeqs5HYoFazt8sO2Yf4BPnBZerRR8DgIOJ5N1QIjy357RDK1xbRuRoP8Mvo1JEnew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919235;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=zcdfgH4mVjAGJ93vseOnYdy29kjFeO0oosyX+ax39Go=;
	b=I//Wc5f83qxwCmmR465b/kcFfVT40ky3f5ZO869mQ8t6741oB2dnwq0rNQPU4lPaNEzH
	 2Hvy+um8+4AbRFEh10kXsg+mrN0NQaz2seQjovFzhZeSUE6LdyPJt5hk3zX1MIRIkvn6V
	 wblgigTyH4Xij1JhyIZlEJx8raTcfeycRpPtxTIqDWnlduQZEeXjag6njT91ZWr7afcBh
	 KGwfbKZ/XZ/Izv0doV6hj40+dhLcejvcnFh6zkWVeeoTEUDrv6fRk2mQWkRfad5qBL4gW
	 4JlNR4sWRkNTzk6A9BudT5mIxJeEGT6Qb/OE5VQdxOKEoyT7ItMRUrxDXc4PPFodeng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=o2Y6byIx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ODaU7UBZ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8C8606A329;
	Thu, 10 Dec 2026 16:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D8C8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=o2Y6byIx;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ODaU7UBZ
From: John Ogness <john.ogness@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796919232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zcdfgH4mVjAGJ93vseOnYdy29kjFeO0oosyX+ax39Go=;
	b=o2Y6byIx2PLL7YBdUbIHEEsh7jUV43qnMieVuJx1i8o7FtJ4lQ6vAzkHCLo/JVmH83oN+D
	eIPUdLNb6ZVJUkLp+In0hNaZc7UpHEMuyd4S8BcjP/1c7U6inNM8ZdTBoIt5BW667rqdTb
	FnMKMfwoV5mnzYgWYwGnkEjnvVflm60G/9Rk4m34nc7SlonMXK7GaSss17zdR9Fa/mZ8ax
	PdVvIwLGWAx8CW0hvxd522d8fH3ApDSKi8yGbb324F/HXdgY9Xg0gUE78lNbf45Bl3DtBX
	kJ8WkWHKZNP/Tx2QyPSg+caoGXN+LdJux/HjLUwC0qhFpUU/ghu+p6qHKqNTzw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796919232;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=zcdfgH4mVjAGJ93vseOnYdy29kjFeO0oosyX+ax39Go=;
	b=ODaU7UBZxxNwwCXe3FZ6UrnJ3E8vFxsOFrhn3EezOHumYSij2sO/DQfCJeqhzb4SaiqsfO
	fl3kpPmAzYCPIRAA==
To: Petr Mladek <pmladek@suse.com>
Cc: Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
In-Reply-To: <axrM6F6kueIpBHzl@pathway>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <871p7pzbn8.fsf@jogness.linutronix.de> <axrM6F6kueIpBHzl@pathway>
Date: Thu, 10 Dec 2026 17:19:52 +0106
Message-ID: <87pkv9xge7.fsf@jogness.linutronix.de>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 2026-12-10, Petr Mladek <pmladek@suse.com> wrote:
> Would you prefer to add the 'p' into the example, please?
> Or is the patch OK after all?

Honestly, I do not care. I was just pointing out that the patch makes
more changes than just adding the nbcon flag. In this case it is
probably showing results from booting with an early console as well.

John
