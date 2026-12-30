Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651244;
	b=T2QIx8xeFugoJ4zTYsxr3auhz7k3gwGIEXN9AqUqMV6XPa0rmu6EOWq4OrzHLgDYlmrm
	 Li3/nItSfrINP/OiL+LxMwQJzatiPjM1micHQlJamTMpEiYI7L8L0OOj7f2JFh7sBbPxA
	 qZWXr47yKab+QBISp8evJaUJRdAEav4wm3zZieEBIufqJNZxemyPS/RpSrR4OLTWDggnG
	 Yva4bCq+0Gc5uH/A9LN528MLY5ZT6zTGr2b6Rigi9tu9qkn4sA7tBzNBdi6ATC5wkWd7Z
	 8r0rR+PTe08z1JB3oN7PyiAAx+nqHFmsdLaLrzqysnFDFqNBBe+RW7k8CYEfY95U3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rj57BkVmUbVik2Mn3qkWWCWq54QQEMq+mjl1UrH2kVk=;
	b=VY3afia+Hepj2D0oIGOlMzchWX/NiMz7szXe18LSQyr/95n+KeI58OF6AbSKBChTLMDX
	 G59mLXCseucPsXoHXQbJamccOTXOEAKrcSq5jrbeDdCuFYfcgmZp7ly0HRF4W097KvWtn
	 pcHXBHz+Q82pwlH5qHDZv1qj4ueYhzS1e9LHy/LCnXMfuK8zLFGlhQr3mlLO1jl2ZUBS/
	 dT6TRE+tRtZ4L1xfXTF1nBLlHtjXv4sV2KsZFb3keUEIqKSnvylmMA8gzkQ75KVWO1KQ0
	 6IWVghqkiMKtChYtQS7N1vbeirBz1SPyxoNWs7RTZTSF8Szh38wA+z5n5rj3kk9GuvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrjBITWt;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B91A606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 17:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B91A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrjBITWt
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so22511405e9.1
        for <linux-fsdevel@vger.kernel.org>; Wed, 30 Dec 2026 09:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651242; x=1799256042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rj57BkVmUbVik2Mn3qkWWCWq54QQEMq+mjl1UrH2kVk=;
        b=ZrjBITWtNnF3Vi0vpHHAqznB+m+nQYPmuYDxE/j8inzG0HKVepgzNwekEohqlBrgWw
         UihFC4oWTkBsgldebD6O+Rey0kw00hoh3AbXoSZzk0DsrfVkMlK87spht3aFacgcliaV
         TwcJyti+0BqEcF+zfHlerFUIaK2j9Zge6dGg48Ew1NjxG6ZpsOEUG2dqQ+XdTu2EN4ha
         dnT2LabCGooHfS7f6qUCH2UfA7+4281ORx1IW4lRqrGdu+zqQzBWLcZXxtVaT2OCbse6
         Kkzc8H5lg4BinYdY+QRL0Df1N2VFbcikWiSzajENKrUkDAMWGLxJDH7zZcT8btucZMjE
         NAUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651242; x=1799256042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rj57BkVmUbVik2Mn3qkWWCWq54QQEMq+mjl1UrH2kVk=;
        b=Yhjj9dAV10J1Iq6XZtUjiAd9lTWlwStoz2W05Z849BTleGHZY4sTs8/MsIoGJ/olti
         3H4AWWD7DXEQXIVmrDmoKUTfDXRq03fSh0LdeeNsFMLNWAab3BkM/Dqc5Ud/YW18WxKt
         vEyR5LqqMaEv2zkX9tk9hAfr+cz/Yu7wezrLm7E6nE9PHWwEW5eerihgZN6329tFJgaX
         K02XmRu0kJUCTnPcF+bdBqF5G5QCI572IEai61H9r6p04L4Tz3+M5xaLJ8VcXczjRSWR
         oYOlludUQ5CieY68XPUI21g3tKQxI0Nz/r9xdGrbfAW56BaAhBbJFOaob+EjXWvdr352
         bYJg==
X-Forwarded-Encrypted: i=1; AL+hErEk0p+qUhjtcBAUB7gCZOpfrWVytX3vLHAnZ/Fx2+vs/JiJ70WHN0b2KxRXBTraqBSSA1N5a6ZNN+SEmLBC@vger.kernel.org
X-Gm-Message-State: AB4q+uGuNXjdPuTF9I3Bvz8c+MX0Y12BNXxSCfTetg5YKtqk39i43d/d
	5RKiSPCTPtMfI79jAUKd/ixOo0H3wCmk0KoFC3uje/D1ot9YrxGp+c0=
X-Gm-Gg: AZFdTZdGmnU+9NkQL3Z9s0kyqjg1ttsEGChNZ+EaIu4313sS7StXMMQv2hp7I4Zj/1J
	AcoLb62ZvJVJC/KLGzN7TW/zRPoUEEy31V8J/u4PCvKRBJ0/BJv0Hkv6sF5+ZD7yuQ4opaOgGrT
	jr5OxL7glcFso54Wg74b8bZK4SHl969sYDKEpsev8Sg8m4Us2gkuund7MQFw887YKD/jderrArr
	Dvtz118dZHCUeIrzotgIepQPjjGZeRytZbMdYKQ4Lxd2odvPVe/dgHwgmBc2+l1d3/1vSiihH3o
	t1jCq5Ehi/s30wjC9nHQrsBXpzG+EppLz8Y7wQL8Et02GmxdVDrLmJOUzrNPac6a4teYK4YkwDh
	2eLK4uzg7kgUcPPj78ccID2J7AWTZqTVpM7WBts9t6ZpF1hXUTD6efuAUTH6okZ/w+AuzZVXfTl
	qLC/udrOyuSYcR2jDiidC6rrRgts4UgAzapd+24/N9ceftrInhPiZeIfcfL3UZi5io7hR+izxJC
	kTmR5Kvg7nOpntFA4wfOXhEM2NwCx0ZCqx3hPhod9MYbafLBfOlT2kf3yHNVrAh6Vbe7NrUpnf4
	VgyCKO6r4or0LaKgm4tB3JM8bXd1+HTwV76hRjk+E5oaBF7bWgLkFSOUoArXvOx9DdcTSUcX+TS
	gKXpCE5+T3oNKsX/eiY8P0Rvm1tLpzQfuR1nAZjqwrnGNKPGDU9u9zCo4YyIesQFT8DfSgQxc9i
	Z0VUKcv36dGDfCx1VRV6Ajfss0m8izLlmw6BYeU2gf2v/oJ2Ah0XOtz93MVa2y8vT/fCLUPEc6L
	o+EhR0OulP1HTtP2g==
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bdcf8f8c55mr439439225e9.35.1798651242125;
        Wed, 30 Dec 2026 09:20:42 -0800 (PST)
Received: from sissix.tail48ca4.ts.net (brnt-07-b2-v4wan-169550-cust213.vm7.cable.virginm.net. [82.14.128.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm749901775e9.11.2026.12.30.09.20.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:20:41 -0800 (PST)
From: Lucas Zampieri <lcasmz54@gmail.com>
To: Eugene Susla <eugenesusla@gmail.com>
Cc: almaz.alexandrovich@paragon-software.com,
	ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	swilczek.lx@gmail.com
Subject: Re: [PATCH] fs/ntfs3: fix ABBA page-lock deadlock in ni_read_folio_cmpr()
Date: Wed, 30 Dec 2026 17:20:41 +0000
Message-ID: <20261230172041.1536718-1-lcasmz54@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261013184728.665956-1-eugenesusla@gmail.com>
References: <20261013184728.665956-1-eugenesusla@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 13 Oct 2026 11:47:28 -0700, Eugene Susla wrote:
> ni_read_folio_cmpr() is called with the folio being read locked, then
> locks every other page of the compression frame in ascending order via
> ntfs_lock_new_page(), sleeping on each page lock.

Hi Eugene,

I hit this on 7.4.0 with Counter-Strike 2 installed on a compressed NTFS
volume. It got stuck in D state at launch, in ntfs_lock_new_page() called
from ni_read_folio_cmpr(), and only a reboot cleared it. With your patch
the files it hung on read fine.

I also ran it in a VM with fadvise, pread and mmap readers on an LZX
compressed file. Without the patch all three hang, on 7.4.0 and on the
current ntfs3 tree (1d02cfd37283). With it all three complete and the data
matches. On the ntfs3 tree Zhan Xusheng's private mmap patch was applied
too. I used an LLM to write and run the VM tests.

Tested-by: Lucas Zampieri <lcasmz54@gmail.com>

It still applies cleanly to the current ntfs3 tree. Would be great to see
it picked up.

Thanks,
Lucas
