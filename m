Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391835;
	b=U4W3BhKOPV5K5PGPM1sg496RAYanBxkEeK3haZ99W/80czrl9NHxnG/UnKm80LiomT44
	 6G/ubJFpdOISWp/U49a2AatZ4YNBpvF53WYWcPUQW+U0dIpO9z/FLiv5gG/zq2yjUypj0
	 KvyP+m6jO62cJy7RWbS/RHI0BMaavKlENmNFFxyjHgUUq2Xs5wAjjYscI7Z6ACmmppWq7
	 8cMsXhU7lenrUTHUZbHSoYvvEahX3T+o04ZgD5jEcPPTXv+NAHAQL4vBB0VPN/NvWlegG
	 oBu4d80yf7pAhhC7e5IIkB5x46pJ/U+N7OleLsQ0WdrVqaqZT0j7yjGVQKJpLi+A8DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
	b=zFyuEazrLObNI7gTxqfezVT6nF2BqVDqD6hCylFuKt/iSIVVPpYpnZdMetajNLjwfgop
	 1g5kj2sZZuqGbpffMajEDqs7CMpwl/CCqMseYoVwVr4+0hL/onjKzncqwoFPwnnwJ1Z8t
	 LyaW3E0XHm/8rBNdu6jkzUl6XBPjYzweQC0dO2mLwd6Fj6Kn1vjL5uZNdwM3aaolVhAah
	 FlYHDtvdhw7yoSrBtsT//d9tgAW7m8JrEfbOpLFJJU/YlZW57FpOIz/Fl8JxvNSJIc4zY
	 d40+diAQ45ikPJn6EZaWHmEIpsYw21pEoUbETtxJKssS+dB/7h30y/pMVx9rjW39pPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPzcSO0J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34389606A31F
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 03:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34389606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPzcSO0J
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so513670a91.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 19:30:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391834; cv=none;
        d=google.com; s=arc-20260327;
        b=Bj/uaZGhNerdx6OtkVYSQcwRZK9P/O41v5r6NKrNtiF1vkVVXfm5+3a8of8NVLURG7
         bqukCd7d23tMtfcokIPERO4cv7rCgkjzQN2GStPG+2CWXSX81TmQr6gQLjsz+m/M/tHr
         owxmzVci403HxPMM5xW4DKRW5EKup54HPLZkUXYERnbA8O7mxJ30w3j4pbITUkNuEzLX
         kT7S1+iex5ZY2hiWV6OTw6rfjPbvCodOnLXB9VL4Yuv+gRGzQWQfAn9FCmaqxddDfw73
         cooR3gI0bYJQOuh+LYpBqZe7287If8Qr+Ruwax3Dw0u4kg3U5i8jxRS/HBKCQzuVLJy6
         2M8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
        fh=ytFfKqzTJnW4Vm89jBs4RvAUUGRheCvaRLSC68+kfkk=;
        b=Af0juX5crMnoX/H05xYF8bzjSPfKpUd9A/PVKpGjbVN2MJct2o40BJsvI1wJMPU8Nb
         8uxsBPsfk6o0/GDN6Z9W93V7lkS502S+4mdsHnMpCXHswoci8opxabpX96uDzN97uLMF
         fVRQ3JGW6Me0KGqFl5DwKh20yQsFADzwv48/NB5glqk/pWvz5i/Mo80dJbv6vx/oTgka
         rLWNxd78aY+dkN/9kdYkNKrtzYM1zXio4N1w1vK9otdyWNrbWKJCmusbrGAQ1TIQOUbm
         MnqpMazLOEkCFQg1tBa3shikNhB4qYcUVN8sO1yh8Zr8cVybOqdTqXKpsLlKgs4RLvBl
         lsSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391834; x=1797996634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
        b=fPzcSO0JDTCdxVZL6Gr6Cih4LQYA6Dc8SFXEfqfPHUe2SyCcdB5Q/uQZ3xdGdmuBa7
         8n3PN2zNq2F/xKU3H62CP6hid6hdGOHESxn7A1pCQ+sFYA/mpjuF7mmerh0TeUPfoYl1
         tqq5U4xCuBEpuRovEOHVYGNs1UcbytdtwbxOVlPL/vOypawNeGHHZcGDCrbCOrVue3ub
         IOAkXp1lvEmhTXIIfN2QcyyX9F34KNGKEOxvXT/2XAzIvSqyDEof+nIivJnpNtYilb77
         DJD3btXLNAbAj7+iseipF5AaRwo7unuB6xicgrtETzg4UICudzt3lPQ9fA9NZfKvIT0o
         oAlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391834; x=1797996634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fl0Pxap9cbdftBYlYDjYZZT+HHLIfvVW6F1rCgq8dTw=;
        b=J+S/wQkU/WsDZ/UWMjD0zUdSLI8G1quCbrHHm/A3Wx7YAfeqCxridRiOzRP1QajmZy
         nPVTQg/NubijtR/sWIj+0gOfRravPx6/GGhM7PVagmevafA87bFb/G5Ae6gINtixGIzs
         U+6e5Grw1QtfVwwWAMQ6Vk0mgQK2ADCYnEmJs69sXt/l1oT8f6PCDG2QTYeKlQxaA8Uv
         X1EjlklE7bBEF9zoKgWAA5vN89xWNqc57EKeu4G1qbknoUanKL55+FFiedsS7DA6k+xM
         fuc8kmfLj6o5LL2GWCH1Uo7Ujcc5+sb0SkOi9TYAFSceOxd1/iaLJjOtAaFjIvxCgCzp
         9Row==
X-Forwarded-Encrypted: i=1; AL+hErGx5BCXRm4Qy6VfAzzhfsKSLH7wzUV0duDGUCNN7PzMdYItMDl1lFCCWgFHbADNBZkCPI6WFCmuReqcumLj@vger.kernel.org
X-Gm-Message-State: AB4q+uFITS7A2xdQ+w414zGNpojw3KrqgrwH7Y4ur5wQKhF7ZzaGs9aq
	x+CxP4MrNcPNt0oYYCkRl0POS5904Nxk7WLjKfl2Ob/6LpkSLPzdpiMzwk66qws7U1yC9kscCPE
	gTkdZ8D8h50rQyfoiZ6s/Wz2/x2Ns4bg=
X-Gm-Gg: AZFdTZc0GycmRqWsZOaN93ac+SZRUIJnMefppo/4lsqv5KJDWjQE2knyu1wNMHVtJgZ
	xfQKxM4dh3uhzD3EipOLsyvPecU0IdjLKVxokRD+hKwESg3DoyvvbcfztpmKb2RZzSLqwNn8Ofn
	Jr6NlQtpcDvuZ3asdLXZcK5pXLo9dTsm43EE9NBfFMuJK9Qm9us5jGgsXLZmmTvKVl2alm7HtLU
	4cgz8PGPglkDg1rR3z1pnjEtBteuxPSfUxa2r2k6VR5HdMCgjwCULAUdQPJ/mLreOzhERbLwVKV
	7RJ01WrwCywn0UsfWsCKd6lqOmWsRhjL9KJqK4P8++AYXmLUHhmGZ8x98zZzfZsNxRBznCOggdp
	smCPhyyGBaFULAgg2MWzIs499mlRzrVCmAbAr0/ASm0T0z0sokRtFUFNPcP2TGfWlOV0=
X-Received: by 2002:a05:6a21:e113:b0:428:53d7:1233 with SMTP id
 adf61e73a8af0-428614b2350mr955046637.74.1797391834452; Tue, 15 Dec 2026
 19:30:34 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-writeback-pin-bdi-root-wb-v1-1-7d677ac2f421@gmail.com> <20261216-unmoralisch-fehlalarm-hierbei-247a9f159fc9@brauner>
In-Reply-To: <20261216-unmoralisch-fehlalarm-hierbei-247a9f159fc9@brauner>
From: Pavee <pavee.zheng@gmail.com>
Date: Wed, 16 Dec 2026 11:30:23 +0800
X-Gm-Features: Aa3M54oLfQDhNlkqMHBEHvXjlm1aCos9kgavLDAqcglN5RliuoweCQBCRKnkZkM
Message-ID: <CA+razEM8aBaEDTk-rt9J3FCSkrV9gfHVNgMCxppiJkZtZBjaNw@mail.gmail.com>
Subject: Re: [PATCH] writeback: pin bdi in inode_switch_wbs_work_fn() for root wb
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	Baokun Li <libaokun@linux.alibaba.com>, Liz Fong-Jones <lizf@honeycomb.io>, 
	linux-fsdevel@vger.kernel.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 00:03:23 +0100, Christian Brauner wrote:
> Suggested fix from Jan folded in.
>
> ---
>
> Applied to the vfs.fixes branch of the vfs/vfs.git tree.

Thanks for folding in Jan's idea and applying this -- looks great!

One quick thing on the Fixes tag: Sashiko has a good point that the
root-wb UAF goes back to e1b849cfa6b6 (v6.18), where
process_inode_switch_wbs() drops isw_nr_in_flight before
inode_switch_wbs_work_fn() finishes (letting umount skip
flush_workqueue(isw_wq) while wb_get() is a no-op on the root wb).

Mind updating it to:

  Fixes: e1b849cfa6b6 ("writeback: Avoid contention on wb->list_lock
when switching inodes")

so v6.18+ gets it too? Happy to send a v2 if you'd like the commit
message updated as well.

Thanks!
Pavee
