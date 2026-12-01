Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796163479;
	b=SSU3ZGhQZvwMie24mYR7J+nMxT2YO8e/ZrtavYICiwO4JSJUJ7MCj+9urB6kks9h9zXV
	 JFxNNkGnjROOnXltFTo3jsXi/Ea1QJ+NQ7rKUqOgNmp5GXsfHoBtfSwXCJLdF+QSM4NMy
	 o1ma98FWPwNJXirqpl9FaQ2mlwriuYw695TSsFZZf/0E0CSIrgCOTDdL3E9t3V4MhCCZx
	 iT0wVWq3/y2I9dP6rc3G4FkNR5ECWpoLjSZYukOUF7qQxDocyq6gU0HAdAqOWbj4xXxxu
	 wvsuqpyPzVyKU1buwrvSOaw2NkSBSa+nH+ZfptOQIAkYlVuhDlH5Tm3a5t0p2e4MVQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
	b=tSmXRaybP3TfP4bkipDLmSXeXSP4T81bTVVVBkPe59j3l5csr3/djIlI7jlSOO6xXqY0
	 +2TU/xsNHB7T3FAqfOh9iMBY6yLesCuQxi3EgEmSE+EOguE8P4gZ3slXNwsKd3JnM4QTs
	 LNTWApvUi3MYHS/mKZh6hRhlIvyg3nnUK4Cn4Tcdi3dGcPrb8PdsIo/7hA0fnh1X3CpHG
	 GvvyVJQykF/gxhn91fYUAc0Qwi2l0Wni9lFgvfpj7XdrysmFlJtzmTzvs5r1zTEN7R24Q
	 LcDLRYQ0hlYzXcTFLm+ynnbkpUYwpY5Xomh65vI12ZrAZVoBX/5mVmrULLNsT3lXXxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932C0606A323
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 22:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932C0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so96922581fa.3
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 14:17:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163477; cv=none;
        d=google.com; s=arc-20260327;
        b=cm9ZTdWBsVpFFctpB0OcadonyM12Kw/8RBP7ArwQwfUYpeqAblcg6C8DneWl+7jKvY
         rAkSYV31JM/zNOBdROrFQryEVBE6ou4BCSRhsK4+b27Vnm3u8tCjMNihditFzxQWbQYp
         8GwPZsIEGj6KACBdPOuBvIqGki1FwfLgLj3og6ueoHMVkesR1IT/Rg8QjiMP2XyRpJcR
         9PCIk2LplDwDpwqSQ1I6aYbrTk+ew7Q1ksZavoPooTS2RfL0h0bBugbAFSc9SF40HkuB
         Cnx8QRSHa1gaAzl697MI3s1ocIB5i/9o3pG7paoxQE01QYY4TlHTuzEVGvztNFgnOkqQ
         Nk1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        fh=hXGQolLzoZIZR5bT0Bx+Q8gkQAkZd611q8FnA903LU4=;
        b=rzJC+d2zh/wfHY0e9AW/xLPqiq1qHPlUZAWL36jZBYOzeS0mQVxhl7S75FkOUG4AGk
         UG9D5MzLcz03zkWCAhtmss7fk5ECjY184MwgXAIUr+FaO3McZicfhZnddKz28zpeRL0a
         8C7aNTj6PhIpc5rt9vWvkUt4xnQQKpOoAi67m0y4FVeNuXsDdqqoxdrfHiZIw/SAI3k8
         XsyKkejNgfK8+4J3js6Z025zv5dRdAQmYeBWHwJovz9ybLSlraqJhKZmMM2k+U9SWZKo
         mi6A4B9E4Fy7vBPJdxbzTRv6dju1lds8lGa4moLo1i+f+9XfK+psMIUxF0zQmEwlMGDx
         OjiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796163477; x=1796768277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=K9BFnPDKGjZK0Y6i8iZXxMvtRBcumVRnYNPOkmZKNsYgXssNteIQPNXksdjUzSFTkp
         QGMkyCALqUyRbOLTFImHFSFytZzRl7cX+VLV609lfbN8HNB1p83Wu6V5o1gU1B0e38GJ
         3r1tuH8K7W6bkPOLhGFeabYI9wm+fRq/wCnq/cyRZ9Sad+rRUjYgOFTwr84PlK4VdKAs
         X+CH1B+khviEE6EfkDfkj2MGWzhMg0n6SnzDIIGYdRX9Jk5vaI6kHYXknkPrQwNYTd68
         6/N7AR5wXol0wjb9gTpOu74XB40pPfXxtn0fTl8Cd+p2i3nYcBaJfcVD3GdmejXN8a/e
         kRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163477; x=1796768277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=xIVnOCfYzt+G1mjhsdyW7a3PvKd4Lo3jrWCmm+2drdYkHwftUMfrsetMO8F9BksXEn
         FFKqXj42zUZaerLdwUdRVll9s4rMUqShNMZBs1mmPze7mm6TgrHYS7M+3NjuskKQPSSH
         LURvYg2H6vta51g1vyksJU8msupkoXSJoGB/kD84l7vLmZYHVlCy1idIBGdCtw+fvEUE
         tYPv0olFfhI5+eaiesrCoGaBteU7giOLwX/s+jp0mAU5yQ3Y8ArJvw7xZi/x6C+lULcl
         XC8n+5T90xk3+XcKZaDOXmvrTw8PaXzFezsfIQdeZ3BNlOeFKbcMv6NZYgtOzDrasBN/
         EPtQ==
X-Forwarded-Encrypted: i=1; AL+hErGvvFTfDUw9GcbvF1UkkYNlCrlomCCax8UTXf93rDnmprwtSwJy8x/ktoLjEP3k1gJc7KoZ5aFDjeM2MtfP@vger.kernel.org
X-Gm-Message-State: APuU4Z/isIVlK3AHv2zkF+NKYnmvV4G2vDSN4OCPKkhn0rPywzDnAHVc
	ytO4OLRywgGRcd8G8WkMNN33F7uASPFDS7UPeD36uYQmJ7lMfBZdk3ennMokDMO3eKH8M4kQ/oa
	zZiJ/qec6SwjyCq/lS6IGM2qGVKvo38XWgAQ3GtVG
X-Gm-Gg: AZFdTZdm0sK9qc63Y4RLbpb5xLstG7EscNOR7wagBTan+8bd4OyetDpEtX5pKhLroZo
	nGveWiM2+NRIAu52exgCzonxULS1GWNOKSp5qz+CnA13RSZgbGDlBZ+Eiq8GZvYxxput4ZAfGc7
	KgvQiw7bilP9lYQe+QqB44SGPQNpNKHdncAseoVek12MpF8u7o+xSrzNeWN1TvZF4wFqu+KGXqf
	JziiHCinJHe06lGAF901UBuaLfDK9r+9v2Zwa0tSbIf5Qmkn7BBYRwnfaq0/SrX8qknhIkFMVVE
	bk6fopuToBRiHXvD9eTFXzN4zBJi47fwxkfOw1Jsg1YA2FZXrWFKGdvw4El45hTKlaSo4Dm/om0
	L7TVOXThWbGJCfCfutC1b1lu/5jywWESRXQ==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11593576e87.11.1796163476409; Tue, 01 Dec 2026
 14:17:56 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
In-Reply-To: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Tue, 1 Dec 2026 14:17:43 -0800
X-Gm-Features: Aa3M54rwqWNHHomGED6PL9OOiKf3mzRzZcduQj7JRPZu_gNsgdysdvmxFfv5SCg
Message-ID: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > when unsharing userns goes outside LSM (because there is nothing in
> > the hook that indicates that userns is being unshared, so it can't go
> > in commoncap).  Apparmor implements it by only allowing unconfined
> > tasks to do it (and apparmor devs are welcome to change this policy if
> > it becomes useful).  selinux adds an actual new policy
> > PROCESS2__CLEAR_NNP.
>
> Sounds decent. It's fine to add the hooks later.
> Send that soon if you can. That doesn't need to hold up the other stuff.

It's sitting here, with apparmor and selinux hooks and a test case
(AI-written) that passes:

https://github.com/amluto/linux/tree/clone_nnp

(The code is drafted partially by AI and substantially cleaned up by me.)

I'll send it out later today or tomorrow, but you're welcome to
comment even before I manage to send it.
