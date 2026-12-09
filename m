Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845589;
	b=m039LVNaedXey/jVgZzXi6AnRm0ce0gdr0UB9DuI6k0I18l8El1mU6pV0S7yhAjtSOe5
	 ARl1M8dB6hh8sUSedJYawdkip4Y2xDAPdFmVGWzTX/FX6GXrPBo3kyN4712XXgNyoq44K
	 z6N5a8cWgDEVdNkJyTOajDZk0k6Oj7ymrSYcew9oWFKF4QQV/ErcQ9MHhzWlLNfY8TVuP
	 k5KUTvBrU2uxa0YraCw5wmmv6Uw9AmliIG/rL85vQVBfgaTvh3GCEmy/LrDMDKwCdpFFn
	 3VvxfOsZUH+Sz02lmtxm4/KeALPCUNuIV3ESCGvjlakalJ19vpX0cCBmVXft56v0okQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845589;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1RN8bKIrZ3RpNFwkRXwnBuBFV1b6u2uEOrmIY4RzpG4=;
	b=jx44pIb6eX/T0rZN7Td6Gu3+WZM3EeJROR7af0b8pqpWQ1AQB7qmwTCickTk7tNKKq+o
	 3tAF/QJrZnmkdgVFZmpz+Rg4kbrsPLzG9DxnvwDsHfQOYW843FL8B7PFgYWOSiVFlRBTn
	 dVnv9j+ZP2JLIGp0o1OlXQEeZdC9iMzEmmjubNHEqM/HtzDHE69PYgonvto6U/Lac/3Xu
	 ZwklrpS3DPz6SQ8hpIMG6/E36iJov7xlCwcHddCT299mjj5R6QyvXDTPEtYaOR2x+AkdF
	 0C4bnwf91dIh6bpsu+mS+6F5LB2EwrJ96pVd1U5Nd2k9fP1Zz9oNuYZ+OhhZKeL8vtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UOI8VDjT;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D885606A327
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 19:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D885606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=UOI8VDjT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796845577; x=1797104777;
	bh=1RN8bKIrZ3RpNFwkRXwnBuBFV1b6u2uEOrmIY4RzpG4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=UOI8VDjTMqFtRZ1FfpUlAo2LX2j6fLTsXDgaXkLJ4J8npuuHrgDSun1vQLQidlfrT
	 2GaLzEfQ0IUZNFZ3cglSNsbsU54XrzQ2BnXb21mn3lUNgS+dgIgaft/6R1MIbpHUAF
	 QJR1C4Aa31DIQGcwDVQKY7nWtWCrsnXZZkHbdFufINyHA1THOl5J7X/g3SD7qP7SHz
	 OFPj5nqKzN6Nu+nQ5mfxqoHCbH1n0E0Wx8sS8ebamtjHMPlitVdaJcXE8SzRMq7F3m
	 zNAFI+7KkjCU/6b/c1Td69WSNkPkyczsLoG1CIBhr021Vb52zTVa+ACSEds8a2HVS5
	 kTuj5BjD/edug==
Date: Wed, 09 Dec 2026 19:46:11 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v7 04/17] ntfs: do not consume delalloc reservations when filling holes
Message-ID: <179684556256.270457.3022257297714866613.b4-reply@b4>
In-Reply-To: <d9e5e344-a073-4c1b-b73d-2f2aaecf4066@163.com>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me> <20261208-b4-ntfs-delalloc-fixes-v7-4-10746df5a0fa@proton.me> <d9e5e344-a073-4c1b-b73d-2f2aaecf4066@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: a68c13823b18008ff7ec7fcdc103779974d800cb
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
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

Thanks, you are right. The race was there before this series. With
8 processes, half writing and half calling fallocate(), on a volume with
32 free clusters, they got 33 clusters within 25 rounds, and fsync()
of one file then failed with ENOSPC.

I did not take lcnbmp_lock for the reservation, because fsync() holds
it while it writes $Bitmap, and buffered writes into holes would wait
for that. Instead, a new spinlock covers every change of free_clusters
and dirty_clusters, and ntfs_reserve_clusters() checks and reserves
under it, before the runlist changes. Allocations outside delayed
allocation, in ntfs_cluster_alloc() and in the mft bitmap extension,
reserve their clusters the same way. The delalloc check
in ntfs_cluster_alloc() now reads free_clusters after taking
lcnbmp_lock, which every allocation holds.

This will be patch 18 of v8, with your Reported-by.

Thanks,
Ernest

