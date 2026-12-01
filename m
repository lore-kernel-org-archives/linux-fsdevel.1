Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135822;
	b=U2JUjbO2aGTowSpmYVaCz5HaDmUM3D+SY/yr8dANot8VWxPM1ZNbrBCtmGALsPeng+AS
	 ZQvl3vfBCQdtli1pTpvNP/1nJah2UUsZoZE73wlzBgF0T/6y+oshcA3UvxJDAkKW7RP1v
	 7os9nYIUwmgLkencnue7ORUdFk2UB37ijF2Xj+JtKTjL2gwyKFcbINmkCxQG5Q44DcK8E
	 AIPuO5WxJRaZkWfvPh3PQtS9L24ry9EhIBfujX/EvZ1Z+LzCmjA82FW0YlZ0TylAcBCLL
	 qI03Zij5peLvDgIkCnMY9Wkbk1Yzq19QnAva+Z5aUE9b91oosDrrZ4YJVDm09fBtCxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135822;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tLuiuFZQoq6aVhLMw55TFoQp6D4RCmabi9q/3Ik0Nyg=;
	b=ezEzVSe1Lyo9fZphEvZUbIq3s5xEV/TzWuVxdctAnvRQArh9NtANCmgN2DfbszX6PWfc
	 IsX3NRwxukaG4uS2sjUmJD1a77yC0xZFNIxKzorGp6V61tpkTR0hachZOj0uBG01ZD9sy
	 pMfAESJjrWWoMAzDDvIqfbso1g5T11bpUhm4vW2I31a3vioZQE48fs4gJzQYKyox0IofP
	 qVfr8Q6Bau+ZWmZ54Ut6dSbeLvj/gdplX3C9XvnyIxnzmv2XW/p4+tvfvpk8RpKI5ZrXu
	 4Z9JHZq3Wp0Rw1hEBq23lNqu5aeFHfS9h6sOTXnEmbx0Y3x/VFvmZamqfBhqQmsBAuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=BXSGnXGk;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB48606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 14:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=BXSGnXGk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=tLuiuFZQoq6aVhLMw55TFoQp6D4RCmabi9q/3Ik0Nyg=; t=1796135821; x=2111495821; 
	b=BXSGnXGkaBZFT1xbod3C0E8+uYHjenFRcr+XT80LDXTisDGAFTQ4ZPxO9pBUg/VHjecokmQLc0K
	kplKhpdACaaeZKMytMwudJ6sKpB/cdSnM8VLqeekyu3B60TKR71fegRak333FdDM1PYqsCvNMNvPg
	3m2/fg50BgmvgPC+yzTyNOC18xxzGp0tJnCU2AWODNgWK/OAEu3aIK4BwzNuE+EbuHFxnt+F43lz1
	V5G2ypV7ADXlYiEzluvTOlqpOs6cgrQx4cUgeNoeaRyyP87t9ZBLY1tdDMxpLKp6yFpC7vhtb5DLA
	0pvhTRh4ck4sM9G5MV1JxTTl1dAoQyD44a/w==;
Received: from [177.172.123.95] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	id 1xYOyY-00000000h0u-0YdK;
	Tue, 01 Dec 2026 15:36:58 +0100
Message-ID: <c10affd6-2006-4f9b-a699-8e8c03eb5d63@igalia.com>
Date: Tue, 1 Dec 2026 11:37:06 -0300
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] shmem: do not inherit FS_CASEFOLD_FL onto
 non-directories
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org,
 baolin.wang@linux.alibaba.com, krisman@suse.de,
 linux-fsdevel@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>,
 hughd@google.com, david@kernel.org, Christian Brauner <brauner@kernel.org>
References: <20261123051629.2547645-1-cui.tao@linux.dev>
 <20261123051629.2547645-2-cui.tao@linux.dev>
Content-Language: en-US
From: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
In-Reply-To: <20261123051629.2547645-2-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Em 23/11/2026 02:16, Tao Cui escreveu:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> __shmem_get_inode() copies the parent's SHMEM_FL_INHERITED flags,
> which include FS_CASEFOLD_FL, onto every new inode and ignores the
> -ENOTDIR that shmem_set_inode_flags() returns for non-directories.
> A regular file created in a casefold directory therefore reports a
> phantom F flag via FS_IOC_GETFLAGS, and chattr, which writes the
> full reported set back, then fails with ENOTDIR on every flag
> change while dropping NOATIME/NODUMP from the same request.
> 
> ext4 and f2fs mask inherited flags by file type; mask
> FS_CASEFOLD_FL for non-directory inodes here too.
> 
> Fixes: 5cd9aecbc72c ("tmpfs: Add flag FS_CASEFOLD_FL support for tmpfs dirs")
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>

Reviewed-by: André Almeida <andrealmeid@igalia.com>

> ---
>   mm/shmem.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/mm/shmem.c b/mm/shmem.c
> index 1ecda28178e3..46e30b1f5ab8 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -3321,6 +3321,13 @@ static struct inode *__shmem_get_inode(const struct mnt_idmap *idmap,
>   	info->i_crtime = inode_get_mtime(inode);
>   	info->fsflags = (dir == NULL) ? 0 :
>   		SHMEM_I(dir)->fsflags & SHMEM_FL_INHERITED;
> +	/*
> +	 * FS_CASEFOLD_FL is directory-only; mask it for non-directories
> +	 * like ext4_mask_flags()/f2fs_mask_flags() do, or the
> +	 * shmem_set_inode_flags() call below fails with -ENOTDIR.
> +	 */
I agree with Baolin that this comment could be shorter.
