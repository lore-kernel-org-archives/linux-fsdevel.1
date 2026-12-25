Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220835;
	b=bYym+OkqMEp8bFRibu82dRXWRKxJO0dDf6kqT955Uni0RsfsTpKlqlfCJXBIwELiJr2V
	 6mwlf/mbpF+APw8nfAtgNoebjFnpOsWLOuPVtWLtOBxibzqkNYqVqn2EXFPLPCNYHVN83
	 rlW/FdMNCdo5YesJPxwPcsa8R0strgZtJUxQR4A8OYpWP9hwBcgrjeoWxFwiT94mHhdV6
	 QyejyEVwZggxD22EQwJDRsejlBdQTgKq11muLLeii+UARttLYqkElON1yn1gGcDjhErA+
	 MiuvZJ70W+n8zo2XM4lspbB4iZwSp1b7dJPvrIGvGQV3LcbBxlV5TAxgs0zIhGNv4cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
	b=3wDBi59gzkguu6voL2hjzCU7mVhFjMiUfS4rpe2HMNT3SSV9TrNLMmyufyNGJvRFJASf
	 iWHth6TG/f00twFl2/Lv9NHRuQ4SJuYc3tEDWSo++zTO8mIvKjI2RG0phTbJoY2rrZTjl
	 uhWXBLz3FcH5lqfUKSYbv6F4X9MLY4IiqRvYeT/8eCOmM/3kKjevx/GdJvf0nO/4xbS+P
	 CJcvaKW7P9SA64oN+qYSm1Rp9MX6ku2rUoG5Wq+uilm1ofV44xDYhMZSm3m4TPPqXnw5G
	 TwxMK5kkRD7nUBNr8dIVF0JDppmKHHdmPdl36WhKUREYbXNYn9JY3YhgOGSJK0gbNmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BBMewTli;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BD9606A324
	for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 17:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BD9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BBMewTli
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso25627075e9.1
        for <linux-fsdevel@vger.kernel.org>; Fri, 25 Dec 2026 09:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220832; x=1798825632; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
        b=BBMewTlizsaFMmb7WiJYDw9EI8xHHi3U5PUHzo9xg8lr5SeOfEJnwFpGQSGuFYKzzL
         4ZFDIWcLIgY/EzxcBx6Mch+x0yDikobBWYfHbGCR/BGuxqs3cPzQHCjBz+FDGGAl/Eh0
         NRCvkmWzsm7YAIAkfIqMXcC3dakZ7cy441K3nEC53wZqEIPgsCfyWgHUtt1gU0cRLqmi
         znnbCQv/tGvnFj67jutA2PqttWqYAoHIzP/Xb6C5cARnKHiRwqjTzoxe65UQrhUgwOtW
         RIRkjKKqIvRpYJNmwzEvHuVBNWXNoR1vcxmcax75zBg+oYW13ORTaN/9X9TA07Cr5may
         2rDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220832; x=1798825632;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5+xB5sOSpaJvp0knC+MRgYvO/LtsC0O6nb4H5/5w4fE=;
        b=Fh2kX9/MYt7WOt1adXJ39OW3ThrFJYE71vGJ/5NdHMtnUTVTq5IK+KXxsz4T6bTTMQ
         7ZAO2lqM8asMgtCGlTc0bXdOMFf+52etat1fS7gayA+V1M1JezENiMtHMIaba/HKQpaD
         Hb1n58OaqMNklw5SFoLMh8wJGF2IT3l3bQNLYpRBTeex3kWSceR3VMdRQql3umqZ8t5P
         7/BLd2RRW7Gbqc2USoeWWSPeryh4JZWzYOWaCHTO8PUtRDvyZEiKOAPFxx0RERQ5EAq9
         A3Oi1UScMxne//qtenRmq0smEFsk2OPwih+6PtyrLiY7Z5WqUUmnoRRUZOdlHMSgfVXu
         JWoA==
X-Forwarded-Encrypted: i=1; AL+hErHgtx/lzrvUWh/OmuO1Fi+nS0tDW6ME5cAkbTERc2+10tT5IwO8RVF1dHv62HTyvZLYFNjVgyX4w7i5Vmrn@vger.kernel.org
X-Gm-Message-State: AB4q+uG+Vyk3/eDgBNIAnRqJjNOpPp48u0lvg6B/fkmxLhUh/Yyiribl
	xZ6faTUfHVoTgDbNWgjNtz5Y3oFmFTMZnicOPLho3Zbd2Nfut0rpDLOiouIL9liLPVY=
X-Gm-Gg: AZFdTZcmzor4jx1M9/6ghSRPMxIkXVtjZ+V9o+OWn+dM/X/Bh2mW2MlDi2NP422BWcP
	a6lXRwtgaY8HLROg10RbYWgl0RZjwl90y5UrKQQPkEQb2rTIh34OshD76hb8NDI5HAPO7nTmTg1
	006zbqTWUP/sdddjaba/rGEIfEqWVNswerGfqdW3/pxJ86H7apJ+3f2pQ8GJs0JEhIjZsYhFTMY
	nZ8t3BuAdi4Dnv5UIUwwIimcwVltROcpf03tor+z0ezA4pZRKVu5FtFsiqvEU5ihaXlSaAduyDr
	PaQuBS3CEpudMgpoxYZjU/vUtmzlCilJg87MM7kKOquEQMjukFBnQpv1S+AwGPzLt37B4Xt87UR
	P+03ODFWej9E8E0h3cZTEdThIs3Jq5rqNoy3f9MSuOZylvMS9vJwVh/GkktjuZFDQHSMXag0wQX
	BXeWNdS+45E7IKqsfXq2tGXuTvS+7PAEa2E4M5IptZzW2SnwuoqcNOlwwEFXLDP6LnXTbBeDTCC
	w4Iwtk4qvOfDphVAjUncFyfrDGToXKiDirNf+aLbp3SbTCvMQjOIZ/XyT1ic7ZCQwmgfO1CVMr7
	4VxBTzmqKvQTN2nCBsA2CQHmeSvV2MxEBRkSOIzNPPRRt/rgnTdJBhEvSbE4dPh2lBEhlPzK/Ne
	RCjZhHCG2bggtzwz//+J89U9UG/UdVEhaxGpce/IroZs=
X-Received: by 2002:a05:600c:8b17:b0:4bd:b6f7:7adb with SMTP id 5b1f17b1804b1-4bdcf8d9d75mr220896025e9.26.1798220831604;
        Fri, 25 Dec 2026 09:47:11 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm523576015e9.7.2026.12.25.09.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:11 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:10 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 5/9] dm-zero: report the target as a hole with SEEK_DATA
 and SEEK_HOLE
Message-ID: <91d7d2d276fde0174e6ab57785ab632d20f0879d.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

The zero target reads as zeroes and has no storage, but lseek() on a
device that contains it reports its range as data.

Implement ->seek_hole_data(): SEEK_DATA finds no data, and SEEK_HOLE
finds a hole at the given offset. Writes are dropped, so a range still
reads as zeroes after a completed write.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-zero.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-zero.c b/drivers/md/dm-zero.c
index 9a0bb623e823..edfd0b857468 100644
--- a/drivers/md/dm-zero.c
+++ b/drivers/md/dm-zero.c
@@ -59,6 +59,13 @@ static int zero_map(struct dm_target *ti, struct bio *bio)
 	return DM_MAPIO_SUBMITTED;
 }
 
+/* Reads return zeroes and nothing is stored: the whole target is a hole. */
+static loff_t zero_seek_hole_data(struct dm_target *ti, loff_t offset,
+				  int whence)
+{
+	return whence == SEEK_DATA ? LLONG_MAX : offset;
+}
+
 static void zero_io_hints(struct dm_target *ti, struct queue_limits *limits)
 {
 	limits->max_hw_discard_sectors = UINT_MAX;
@@ -67,12 +74,13 @@ static void zero_io_hints(struct dm_target *ti, struct queue_limits *limits)
 
 static struct target_type zero_target = {
 	.name   = "zero",
-	.version = {1, 2, 0},
+	.version = {1, 3, 0},
 	.features = DM_TARGET_NOWAIT,
 	.module = THIS_MODULE,
 	.ctr    = zero_ctr,
 	.map    = zero_map,
 	.io_hints = zero_io_hints,
+	.seek_hole_data = zero_seek_hole_data,
 };
 module_dm(zero);
 
-- 
2.53.0

