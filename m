Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751797;
	b=3iBBtOkYlubYTnGpLo3E/cZS24K1wGfg1i1BJUBFwJ16k45tRZvM5VcV/apVI+Swk+ge
	 PyAfFWJPrKjLqJL1YCwh4WKX4q5gxbTF8JWDlXFJBD3o2RRQ+jkmCuya/jE7TXdLgkUqU
	 DzaoupUjoX4aiIGVd2iLEqys6pvvMwswkSd4X2k9DbH/LoMlXwW/HFWlgcyRrB8ACWfIo
	 LiuP3SxxxJEVCWhoLHtDEdflxuELf/eWuPAsDtav5bUiFWo5Gso/ruc+xNPpNRA22LBmw
	 Yu96jfpKQWyiZpbF/agaeDjgyhq1bw8VY2otttM3TE2rI0Jli4vpdFV4RgBmFi6CYpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5INesOcuifB86SFKzvht8SMpABC9+eQfcJTFc3zP4jE=;
	b=BjT/dS/G6AyYZTcHqHveljC8ifeHpMDy4apPFXD7q8DtwF5bh5gTkQZy3bR6OymVKesV
	 mxAvrgXDZS8YdAVGzG+4AypDOsFnQCTUFCFc/RMldGOTe/ULgTJIvc6pHTf33cIOx8klx
	 9Fqm8ANdYapPcyJxd77sxtOLLG1b8ahCvoCZ7p8umY15mB7p4zvNY7HgdTUw8ND4qU0qv
	 nCVIOvCPYV78U26S81Z2mrtPtwbfZ1q0pKbLi/R2RE7gSjCtqREd+uGnIs6RKOx6nZZbq
	 x5ZOgmQZuXg1IbsEjSrnxwoAN7aasg6Ij4zShp3E2eG/op7zrjSF8XhvUCssd5aH8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YDiiWf1X;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6983B606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 17:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6983B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YDiiWf1X
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862ad1e3959so83393a34.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 09:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796751796; x=1797356596; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5INesOcuifB86SFKzvht8SMpABC9+eQfcJTFc3zP4jE=;
        b=YDiiWf1X2TmNuPbzM5riprVR6x6Ks5UBVfCu5syYKeV6UqAsMwurIvjHjlyucCbjqU
         QWTtJ/S4sGPYlUV2ekvzPmYjoWLfg2ePfdlnDycXmorUnN8w4Rx+NbHgS1gziUZIknhD
         0W/Tt2SB+5J3FxMw/vocR8n2HCS6dbMRifqxV8r16OZYZJjU+leBLnFnxEIlolhRAxyK
         MTxzcipaJ/PG2E/qGaR6RSfTl8YE9XB5OzncN7Y89Sjj5UsZuE2Tsvieew2jcDWxaK5n
         ChTe0pjhksZPqCdqzjWxOXuHh3juSLAqyhjD/6rFHQoR8IJ/zGRq1+EhHl4z8Reo1nv2
         dKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751796; x=1797356596;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5INesOcuifB86SFKzvht8SMpABC9+eQfcJTFc3zP4jE=;
        b=q5vW2cYwdDnL0Ff0HrMHrAGbojfW/Ag4OSLbRLihnGPew8+r8mLAwihjOX+XvDElK5
         +vcN4Wm7QwHZcl0CD4m+2D7c9YoHInIdBnvKN6t1SlRv4d4KKvjR9G63XG9ErvqnCYFE
         1kpOVO7ElqrWmcMeyHZaWOUx3/6yZIwnXGyqd1T3MTEkhCRCjg1fnSY9Wr1pJzH6Z6rt
         5rSayC3rGnnRsZ5HKMRn93DgjYNir3bZi80lzkaDS0VL2sJ5vfW7W0NZ4fiAZREFiK5w
         JJn1yaHgJ6RdcUGy+IWDplVW6tsXYrK+CB8z81PDDULrZsfIMbnLdyh9+RKvScQNpvPc
         LlDA==
X-Forwarded-Encrypted: i=1; AL+hErEoN8VS6vQ9ssVCV5CkBgng2/HYiQr8mHQgAQRQ06TSUyNAuoNkrml/JfzV92HN3ooe1RsV/ndU2qf/SQWq@vger.kernel.org
X-Gm-Message-State: APuU4Z+Of2KdptMvWD5tn70ssbTPR8oWQCxTCeByaPgy7AQl1alqllOk
	3OCUwTUVCbKpNCI2v5pNf4dimYOiE6+9YEOGB5x4C59mnTjnPSruHbgXgxR2v+u7PvP+vp5QX0u
	VQdkSnSRmVkt7mWp0DEfGQm6T0skZ9w==
X-Received: from iowj17.prod.google.com ([2002:a05:6602:2cd1:b0:9ea:45a0:994])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3209:b0:571:b166:3d5b with SMTP id 5614622812f47-57f93e68092mr92185b6e.56.1796751796226;
 Tue, 08 Dec 2026 09:43:16 -0800 (PST)
Date: Tue,  8 Dec 2026 17:43:14 +0000
In-Reply-To: <CAGudoHEF-eAh9QULj0ie+S=iPAOfeZvqft=6VrHCOUBecUiSDg@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261205132700.3482493-1-zhenwenliang@google.com>
 <CAGudoHEjY3htJnV8d-K6YsqC6YRHibpmgSXisGMOJfKSdpYsag@mail.gmail.com> <CAGudoHEF-eAh9QULj0ie+S=iPAOfeZvqft=6VrHCOUBecUiSDg@mail.gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208174314.1629839-1-zhenwenliang@google.com>
Subject: Re: [PATCH] fs: order the i_readcount increment before the
 break_lease() check
From: Zhenwen Liang <zhenwenliang@google.com>
To: Mateusz Guzik <mjguzik@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

v2 posted: https://lore.kernel.org/r/20261208174049.1624612-1-zhenwenliang@google.com/
