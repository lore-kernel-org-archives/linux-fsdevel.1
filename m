Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798491947;
	b=HrU17RV1MA4LtlxVXD7hdH+APVVRgp4aMoFqJE04sz9ncbahG0b3cD/+ODUaMdVoAVrj
	 dwKFZwEeHsiUCAb2FZZzvRLa+fevMfiqXCI9fXiowydWLLsQDWKXDtYAUD3vTybuPYvHc
	 cFwZ2guu44NvcFx273l+YYFM5ssUNoGvZHFc3zfyZHExWrZFjMHwFUw3ZwgxQjBN0jwgg
	 zU+n6/MrDd4fSi1BE3CYzW39gRhQxxOyYj3XASodiOI4ZN9s/DHHSRIF4ANYNgVqryqJC
	 RVqFHKaM66lWHKpqb0sKaSAzLwJj5B0XwnzVBJSbPPTq1GUx1Hd5I7sczAei0TmXRzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=MVqx07XjIVITjTfuplQMDfUM/HPLu+WsdE9KEV8bFok=;
	b=VzzBF+xUeujG+yEZxUIMk3eXGuE+gXimANdlQoEyb8ySpVYk3hUNoDlQZnkeTCK9fXhK
	 mzWhwS35E97IiVs2fvUeeyeJru0Eds/9iXXVU3FiPk+zhfMPQ8+X3Ohlo9rIEYzp5nL76
	 7iHSfx5+gb+Yn71fANMcdHgB+tfuzpK29fAiJcIh6eeh93tesnQgT5WDIioMvC82S+LXC
	 2I5VpX8Gc3tD/RJRyFmzUAaDSFuOAdBtabCH1+bW3xkanmDyfU5IRtg64zcxble8OLWDb
	 69l3ZSpI5FIBKOgAP9U2T3n/ityBGf/pdWnV9axUa8fWIN7uNw8VWf6AcuL3AK65AKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7TOPmKj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA47F606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 21:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA47F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7TOPmKj
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso2971228e0c.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 13:05:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798491945; cv=none;
        d=google.com; s=arc-20260327;
        b=lUt25djuDFV8hV1UMu2G7BC61F1/ad7fMWRPDSypOArZLhj+yYmDVtmVHhAj94ImUR
         2V9w1CRRupES3V0sz2OjLYsMcgdtXdZm+zPsqYxJdSfBNrbO/DHpfqe8TegwSoiRJCqX
         sV4MEOo0hCfT1CWkgQkhOg58/ioGHLOp65tIp4pvrIMbp7r5XIBSB46/Mmogj9pQu3tD
         p/Af0wSTJH/xAtQ/8hILZ50sdgEOD8yJ0UZGUJeuwx7J33uhgLsc8itohElNGwX+lS3s
         8c5wLalavXReeMyPjDNiwkar/CN+jht+4GC/gM389i08or0lYM3t/VikYzC5HTKf5sh+
         6x2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=MVqx07XjIVITjTfuplQMDfUM/HPLu+WsdE9KEV8bFok=;
        fh=ytv5QLi1Ja1gyJYSprMQ/Pjr6vAcO/V4VTBicRkqyjU=;
        b=jLEkVN6S2r5P5Prm1Gbp8vz/+JCq7Tgwf6TpyqBkaUE4NHIRgrtIK9jyRI4rAMJ8PZ
         Nl4vyZCCjUr+LbOF5tOEOrfYSmjqVuPvzCFMg5ASx620F1FivFgGjpI9C3qUVjkWLs0s
         f0mWmOpJKWtxvihcgp+kaSQpDvj4d1X3kz99AMFDrU/BGg4/T1tIVVXFigLBlfGe9yhx
         sPKAczXa3lvVH2HXOWc08wrWS437+O6VcPpdHGiwH3/wR6fhF5/AX1AuWvc49wDPF7Ak
         cOZF/qzGQN2KeOpqAoujIDFXdytAptXtT6UoZKapxnVLQFI6s0u5GrZzK8+v6xXClkF1
         fvMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491945; x=1799096745; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MVqx07XjIVITjTfuplQMDfUM/HPLu+WsdE9KEV8bFok=;
        b=i7TOPmKjJ3IFhFGgrLEutQJvBMAKEVbz7pCaVXhARk4SRKuRGYBJWBKI09kgVTZ9Sv
         JHoqxjQi8g2pTgo8ojjeQfHPPWJxfckqCjM7cD/w74qdEq2J4dJNQ+/Y2/O0QNTu6GJO
         BeJ14WXmEsJwBQImRRIPsmG+0TZLspl1uBSIJESN9V6otFKbAy8NC/wXo8C+ZGFTRyhh
         iUqwGl4RxvzcXXfZW8EQp8wNyc3WGmJelrnPWLFJxZxnZDM+N+W3Xt+sri3MVCrU9heG
         na3BFD99oUQ7YMEz9m0v81HZOi0UZXYZute6bdmWMAtGJNNGU0bGusF91XbDnrhLuL+E
         GbYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491945; x=1799096745;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MVqx07XjIVITjTfuplQMDfUM/HPLu+WsdE9KEV8bFok=;
        b=xrEhCaz8VZitP3YyzDAkOnoYZ1n5j/piB2ozZrdRt5zuNahWVJDDRlRmYbHZSXQLwz
         r8B+PGN9Zua8mCrjnSJ+fv0bZR/+F7Gmp41cpQz6uqc0vxlyLiyX39U4tl7BtFLVeHOE
         dnfqs2ThKYq289O1WLeWssff/y/5TZksqje3BpnHVJmo702W6f29BrAiEEVGsF+pgbcu
         1dXaYkT9zKtLUU9cswWNZMr7Z28w1UPtlOdm1qvRiGDBK7+JhHUhsdtYCacFhxaH/Qsf
         PhuUu9BKGIQudqZNiX3dFGuhkX7zMCKvPgGxo+9kfpdwUXiXZEgz9RT8LlGOmutU9x9I
         UmzA==
X-Forwarded-Encrypted: i=1; AL+hErGImgCx35QrS/ep4jZpnJlTf+Sf8EPH84ZkfL/ZTrSO9ljXCRwDFMgce8X/2292OwacJYWA9lo7GNUvTEFN@vger.kernel.org
X-Gm-Message-State: AB4q+uHq2aSnuJDZHY9IGWJkNC92ldVNEk1GhsFkCTVaiZLSlS5jEzZc
	Bu0BxThODioXAfzOkicnsKTTHNax+8kKHUQdsY/IZFMYa/kBA3j//Fi/dEgjKkuYOlcWt2A0gE/
	2MFWK3be3wuOhOMYnu/sdqKtGnM48weBr78tN
X-Gm-Gg: AZFdTZekKpDQNzO6f97GrGuLN9jJnncfLXAutZJRNUEX9p21/EzpFCXm5myYNkMvonO
	6Pfcj+hKx7HQyOLwa6+L+FiPCtC6CIW0OXDJcSV4iljQhwe55vkjhTyszxcAsHfsnqU7kt/TA4Z
	SWovfKTkouekUJqeYvSq6O3VGw2Ro3qTBEguvwjQb6sjRe87iYTrIAPj/+tRmn84E7obk91VTdz
	iozb6dalUZHDj8rMzmmTG1tK6Keud7yCgTOfQlntSga1FP9B7fiszzW5E/PcvYyVoZpsyL1aSTS
	qIzyGuJe7cJdq0IUseWF6cO+syn55F702IaPsWDYnizmUXo0as46v+WPNrgHqn4gIHXVpjLoo5x
	FOVYVpCud93c9r3ZihsnQFWsaYoGKVuD0hseOXanoQOqb5cSz8EGdY90qM6aGvpt+ejh/Sicca2
	ixuL+YgFCR7mhdBYIh/QZxQM9IeF7r9HNhyq04A2f1V/HSwZC0bJbun/KIcjulggAUo50QfH0vT
	ohFMG4Op+eXudOZVAfA0Qddow==
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id
 71dfb90a1353d-5f1f4bc434cmr6570625e0c.8.1798491945406; Mon, 28 Dec 2026
 13:05:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 22:05:45 +0100
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 16:05:37 -0500
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 22:05:21 +0100
In-Reply-To: <20261227183714.6ff680df0f82a6f494bfcfb5@linux-foundation.org>
References: <20261221-perf-readahead-empty-batch-v1-1-70940599ad55@gmail.com> <20261227183714.6ff680df0f82a6f494bfcfb5@linux-foundation.org>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Mon, 28 Dec 2026 22:05:45 +0100
X-Gm-Features: Aa3M54qu1OFNF_jhxyBUe6AtTyl72XO3rjspffuZeJUaeUpf_OgMZ3fPPo1Hg4w
Message-ID: <CAKHwh-FrcrW2BAj6vhemz4BizjeXbjmMVP_gXKn+yBJe3Nxkfg@mail.gmail.com>
Subject: Re: [PATCH] mm/readahead: skip read_pages() on cache hits with no
 pending I/O
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

> But perhaps this would be a better approach?

Thanks, I tried the wrapper. GCC inlined the check, but Clang 23.1
folded __read_pages() into read_pages() and kept the call in the
loop, both with and without ThinLTO.

With __always_inline on the wrapper, 128 KiB POSIX_FADV_WILLNEED
calls on a cached ext4 file took 164 ns with GCC, down from 205 ns
on the unmodified kernel and 171 ns with v1. Both Clang builds
kept the warm-cache gains from v1.

I'll use that version for v2. The check is in one place and the
kernel-doc stays with read_pages().

Thanks,
Peder
