Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449700;
	b=tQ+wComUqUDUZP8HiXJkUVXRNtL7tLA1STwxxESyhrQQeb+qNV5WgZmWugppV3S4jUHX
	 XE2SX21qN4OroVRpQ3lcVEzGXCS52NKKBxdsfDvxcbmjSGQbkywXH0nMVh5gXtJbMPJMp
	 ++XtWjBv4YEhf6Xv+GquEzzvdgwVCN/k7uc02cnsKCYR/tatmnjSE46Svew/Zm+EgLk0O
	 LwVigMZrK4ZmAx6mAofo+x9ZzLcWvGyWUL9dDmh7kO5U/lM9+cjxy2/SoC68FBCqJD5Br
	 xV1waJhZ1jmZFMG16t+B6pTHU3NcpkGSGlV14wCZTHKFc0KuOfgWIcksr00L6SbsiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449700;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N/dEwARNCsUmWekFcHsj7KoPE79BowXX3Uys0ZAnwLg=;
	b=n9U/5QWKNKzfVtunwbdHqHuu9tBKG6wl9Fe8rFYbDPeBZ6abm9+lsN+wRgwxMCGFdBsJ
	 FN+D8CEix+Su0Jleejs0Ntv6XrmII0S+ZUJYOdCLxpnuS3+bQS6lDrzaKVXdsUTx9I0RK
	 aOg41KttAa7vsqwutVvn1P/a/Udi09en3XBuTf5AziZ6QirZWp3SCVycrQVtA2vNGiZTz
	 C12MYojneXvAJwHe9Or3wDRRxv6HeMVkA/DzY1YliDfovsCyPUF/DhR/jLdBU1c4VYeVr
	 NeafV/r8Jwp5Sjm3I7rErLOwGcheBmtaN7v+Oqowu9Zz6uGeu071AwHJoW+bO9KrCIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=WRAt4AZI;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=WG6oASsc;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E43606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 05:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E43606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=WRAt4AZI;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=WG6oASsc
DKIM2-Signature: i=1; m=1; t=1796449698; d=talkjune.com; mf=PGIxYXVqeWhm
	a2FuaGh4c2xxYWpzendhY3lqNTVsc3JpNHZraXp3bnV4aTVnZ2doM2tyN3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWZzZGV2ZWxAdmdlci5rZXJuZWwub3JnPg==; s=
	cf-bounce:rsa-sha256:Hwy7p0HwOn6eouNbzAl8IFqfOq7U/GUdnLMMOzpH6ML6jys3eVj3
	DuXyLe8MoUPIstqJ0/1wgrPtRkRXtKxz8voJCbIoN0ABRYQ9kBtAusZj4bT6IeNM6rNUFqur
	vOsUF/VXBwxRloHo85gl4JvpmkG73FrMIEgHoFDiXyEFR/lC/4MUW8IfgooQEr9TmD3U5/Hu
	nTAv+BcO5vlZZaIqZHFujUEQK+kjyO2NJjZI9e6ZvYKo7YaI2xBNxqNi8GyeZ7UGHQ/e/uL0
	MWhPkMixAi/OGw2iH+AmGCgpJPpcwQRwABgYGFd//MHtyEGPXBSnlN1kCx2AqzVUvc6njeVF
	wQ==;
Message-Instance: m=1; h=sha256:7oyGhKrwqgdhX9wjs2FOZYceSdRtU1Hu4uyQH269
	Cv4=:tFIMuFq9u26atTbyZ23entM08s8hLkg1qKYKWZ+2ilU=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796449698; x=1797054498; bh=
	N/dEwARNCsUmWekFcHsj7KoPE79BowXX3Uys0ZAnwLg=; b=WRAt4AZIIgRflOj6xutKM4TSq+O
	4jhKtf8VoWDeTh7rUeZA4AIdb7BlhQSP1D6QbvAB1MQEGjtBJQFb7IKHatt5iYjSMu+0eaMLe3G
	Q95oJRVuGDhUcoUWYh5O7410myIL0mIai5yZ3TTgnJgGHTcfxtnd5mdh68JX5wDki0JBUc8ZqKN
	A/YBBeWYddfqG8mFGpKOrBjbZ9mjBFWUVBVSPHmOR3XQQYzezRFuC68yBkiVoWeDYfx6FAXNcnq
	3k88zqaOlemXXINKFugQW4OzZoeRukDWrzThQzrshmRNZRf3YZUjq8iVjZeGg3Xyry1oUDdOsxz
	nMp/+niqbFr3Sng==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796449698; x=1797054498; bh=
	N/dEwARNCsUmWekFcHsj7KoPE79BowXX3Uys0ZAnwLg=; b=WG6oASsc1f6LrWXXrHlycPHFr9q
	n05afwo4Ose7/FlLx/bZyQaSg/gsvyPQH0jOVplfCLq4WpcdxeH1rRjJjcWx1xt9uuKjMVP/JBZ
	qRQXK1EmoyTcA6TGnca67xJUwJougOm4XaBbwaNMuWn1/T0JSLqw+xAfkHzavpdRerLC1JPa2dO
	FP8C7aQGn9ZNxn5sVuJkl98/EMPj8WleKg3khedZB4OwC7DpRJvqYUmoXXTgTCVGPCaxeSuCtc7
	5sPt3baP+qSHCc+2TOIDGBL9CCp1vzL9jzKYHItAp8N+jwIEblPanG9O8PWEoSYG61lH4OP3+MF
	FYEA9RpEFf+teoQ==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
Date: Sat, 05 Dec 2026 05:48:08 +0000
Subject: [PATCH 0/3] coda: check and serialize Venus replies
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

Three fixes for the Coda upcall path.

Patches 1 and 2 check the symlink target in venus_readlink() and the
pioctl output in venus_pioctl() against the size of the reply from
Venus, instead of using the offset and length in the reply as given.

Patch 3 makes coda_psdev_write() hold vc_mutex until the reply has been
copied, the request is marked done and the waiter has been woken, as
coda_psdev_read() already does.  Until now a waiter that was interrupted
by a signal, or that timed out, in that window unlinked and freed the
request while coda_psdev_write() was still using it.

Tested on x86_64 with KASAN under QEMU using a minimal stand-in Venus
that sends the malformed replies and, for patch 3, interrupts the
waiting process while the reply is copied: KASAN and list-debug reports
before, none after.  Not tested with the real Venus userspace, on other
architectures or on a kernel without KASAN.  A reproducer is available
privately on request.

Found and written with an LLM coding assistant.

Mar Dominguez (3):
  coda: bound the symlink target in venus_readlink()
  coda: bound the pioctl output in venus_pioctl()
  coda: hold vc_mutex while completing a Venus reply

 fs/coda/psdev.c  | 21 +++++++++++++++------
 fs/coda/upcall.c | 23 +++++++++++++++++++----
 2 files changed, 34 insertions(+), 10 deletions(-)


base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.53.0


