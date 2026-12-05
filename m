Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796437606;
	b=2EYakUKz2qlpSkmnrNOj55HZHBefA0sQwFyyKbJ964Z8PpZkqXCwuRnwTttlzA9iBSTm
	 d495wgNyBL9tZp6tDfTBq86aBBCcKIhbRhWeoL+S980QxZ9L9hVzPr77cJNsZ9d36avU0
	 71r+kE2QYwVDdEqyx89kdn4sxU9O1nBc0Rc3sLHHbsePJX/phrj6jCheY5l9goMnS9iUk
	 jvkHMKm/gPfBzj8j7Qu+LmElec+5DMQJyowlAVvuv9mIU0pzEyN3QJux+FZnvMjrppzSU
	 XI7/ACsm2UCtAF9X9/07oRALLeJ4seJFtroLykmzq3pc00P97gxqBtMH/LaJxDVagqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796437606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MDTvBf9OHci78thaPaMyVj/STWWaSEMWJYp0u1EsPSQ=;
	b=U2PJfPPOYr5QQhxPnAxjsuwpAcJkdMvnrkdKS7bWuxQMo8Lct0zJIdnH//jXKpaUO8mf
	 eD90e2+A9ZcrMsV+Fm/+bdY9J5j4uk/SYiYEfgTEoUuphXSUFN2otPvOMoq2Alq2M8xWW
	 WhlXJIBjHP76QGHp0Q1tgamv1f+4gw0cA8r9fS/WkiDHeGGBJ4qFMehcCGiEsv2qUBMzp
	 qT66UZGIcYJtrDFqBQgO+aC4JdQ5DS3dMmZ/UtSaqbugSAbaJQgyndG0Tqr2KJ8jSSqQS
	 9Y+gWdTOrvAV97PlQStIa7bodImelgtvpew2kDLHZzhRpMFz0UCNdnK9gow7wu5ZZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q87ssgRR;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0642D606A322
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 02:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0642D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q87ssgRR
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb9379a835so9592895e9.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 18:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796437604; x=1797042404; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDTvBf9OHci78thaPaMyVj/STWWaSEMWJYp0u1EsPSQ=;
        b=Q87ssgRRenFkhlosMx05TY9uEriavDpTjMMU5coc/cgaZCL2kaumOWDwm11e5O4DbR
         bp2jnxa7teVAIUnZ+pxQNhG7VUsI3kVMvcWklB7laxBQWuXkX7Zh2Ua/zboiAq2pxGsj
         X/WNSuDJTiKlI+nv0zDMgZjs1BOQLIfkardZQogDiSradfqM4Q43MHgU9sG6OxqSGcGW
         akaywXY/QdoBPqHIbrFo82C8GCZJcbAnN8r/9HNV3WihNn6bzeVRbmIIq+cYf4ZycRT4
         XoJdNRVSbGTMTOhuoIfKfqUY4KittbDw5MrNrmOAEhjGCdCZrkJLc8a1cZ7POwxVyHw1
         qRsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796437604; x=1797042404;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDTvBf9OHci78thaPaMyVj/STWWaSEMWJYp0u1EsPSQ=;
        b=wbySz+q/MqJSkxLGieVqKsXe7q3GbuODadXK6aL9jDaxa6nmCl5S0LCKsPNcWbSbiI
         cNaHqEEXOhPgtIzKO2fxmBh3OB2EhKU4iyyjQCx9eFPcpANhfa2ts8Hrl9VTLX9tptSG
         /XD86CC+kaQ4RQ9FRcD9S5zrLjEym4XPtXWQo402iPOw9zBpN6hhyYfbmce67/ea37q6
         x1UPNg3439uzNXUMSWRV0aC5/4/FNkcb63xcJB2MtFrVoEpBgzmANjUZc7GO7PkJwbef
         otgDa8NRd7sm33P8yIvc6ZN/FsFdI0yMJ79GPCaMsxPsk//ew6N/t0bnu1V1bqHIXMoB
         dOAQ==
X-Forwarded-Encrypted: i=1; AL+hErE260/++ieAX1i6gZX5qQxMe9pyVeq83/LZiMOWizCciNohHovWOrlYwGybTtu2o1Uzq5yBCC5SsQgo3hTe@vger.kernel.org
X-Gm-Message-State: APuU4Z9UhKwTQGWF8MdDDhoy6GO52W4AuUxBo2r1G99OYmazzb/lwoOI
	MJ930w8Th3M0EZI2Zcf9SP8KQzy6aMp7MgVrKodAhlUmQPgTQmoI7xmbkkASolXoEGAeU/BqHQ=
	=
X-Received: from wrqy8.prod.google.com ([2002:a5d:4708:0:b0:4a2:f12f:819c])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:c08b:b0:4bb:7033:de79
 with SMTP id 5b1f17b1804b1-4bbeb8d11b9mr47475685e9.35.1796437604308; Fri, 04
 Dec 2026 18:26:44 -0800 (PST)
Date: Sat,  5 Dec 2026 02:26:42 +0000
In-Reply-To: <20261203175501.288404-1-amir73il@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203175501.288404-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1.663.g77904e546d
Message-ID: <20261205022642.3106352-1-dmnk@google.com>
Subject: Re: [PATCH] fuse: refuse kernel-internal files as passthrough backing files
From: Dominik Maier <dmnk@google.com>
To: Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: Christian Brauner <brauner@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	David Hildenbrand <david@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Verified on mainline d06ce6f1eb5e in QEMU: sealed and unsealed memfds
now fail FUSE_DEV_IOC_BACKING_OPEN with -EINVAL (blocking the seal
bypass), while regular and O_TMPFILE backing files on a user-mounted
tmpfs still succeed without warnings.

Tested-by: Dominik Maier <dmnk@google.com>
