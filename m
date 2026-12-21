Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839877;
	b=ZinS+jJSobX/fQF55i21Ccf/HlhyxcrKxFTMeOut0XNT0o/rBa49g30v+mtMwBZCmdch
	 NBrtcDg13fAmuqgwTLRruQBQW3CS2s3jUYfQESJ9qCJ8kaHNApcxhxHypJ4NUNfHfPqPJ
	 RUAxqIehVnWCJ0Uj1VtX00t/F4Bbkd4RDuv6CxVlRDHPVjjYCs2o8jHuTmkXytXsdy0QJ
	 S3i1gV/kJ5APNNYzjYRGfXXS3gDq/uuGxHHwX3FP0Sjwu0lHQT7EhxKhyfHtuqWRjxHuT
	 blDH+Pe+/XPricxCk8aQ8CFsoipTWECZK3/sEOY7eZZmiGsQpG0/ldRzDX4GnZMCFRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839877;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=/UN8OAsfGHg/LnnILzW0oqs4o/Ai+AKg2Hl9j7mYqeI=;
	b=I71hQ8dyDOKrGc6mYEBid8m4akN7CJkeYMAAtVsvX4qWkeOS2fwZuQmVwAVU6yy56HOF
	 it6t0YAUxCplMs2uYLc5tDNwd2MormTV4CsKoMGXD1GwFvANJII/5ZCONJuVa6oaTIXY3
	 LQQigaBfCmnuU8mpm3YVa/Hs3yRMvqYYQtSOLsuxx7Gb4GiRGiAFrMTQQDhAeFEpj+/ba
	 d0PR0YoWJWMslsRheRmvbEpRXUJEUaIWyf0Y8UoOmU3YP7tM9M9ykOWSx1nFJyzkHQZL/
	 iVcMbLy+USYz+e2QmafMwhgMF2duec3Rc52Po562UG6cNa8Tm8VmZ/4F82mbDynTe7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C9Qiodqq;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D2C4606A336;
	Mon, 21 Dec 2026 07:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D2C4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C9Qiodqq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=/UN8OAsfGHg/LnnILzW0oqs4o/Ai+AKg2Hl9j7mYqeI=;
	b=C9QiodqqCEzmp8s9lNdFh71qRghqeTviP9vq1Yg3T7rr9meUDEnTu+wBap88nX
	jUgQATxj1Uc1ny5KYJvcJoYNPSQ9CF97A0QacHVHDnRxbLVasFe8fRO3SPwyqrmS
	tKre8bNFoQFMQNLghmNlfZ98o/p7qvUagK01giY6tat6g=
Received: from [IPV6:2409:8950:745:64f:c722:fed7:18c4:a3] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3fwrh2yhrhmvzQA--.59289S2;
	Mon, 21 Dec 2026 15:57:22 +0800 (CST)
Message-ID: <788aeedf-7e4e-4d88-84f2-b37a1581f973@163.com>
Date: Mon, 21 Dec 2026 15:57:21 +0800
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
Subject: Re: [PATCH] ntfs: check the new name of a hard link against
 windows_names
To: Yifan Feng <evanfengff@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261221012820.74133-1-evanfengff@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261221012820.74133-1-evanfengff@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3fwrh2yhrhmvzQA--.59289S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr15XF4fAry8Cw1rKF48WFg_yoW5JrWrpF
	W7GFnrCFyIyry2qws2qF4rAF13Zw1xJay5JrykWwnFy3ZYq3Z0qFsYq3Wjvw1fA34rXr4j
	qF4IvFW7Xa1DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UxgAcUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QIU3mso2+L02AAA33



在 2026/12/21 09:28, Yifan Feng 写道:
> With the mount option windows_names, creating or renaming a file with a
> name that Windows cannot use fails with -EINVAL.  ntfs_link() does not
> call ntfs_check_bad_windows_name(), so a hard link can still get such a
> name.  ntfs_unlink() does call it, so the name cannot be removed again
> on that mount:
> 
>    # mount -t ntfs -o windows_names /dev/vda /mnt
>    # touch /mnt/PRN
>    touch: cannot touch '/mnt/PRN': Invalid argument
>    # touch /mnt/good
>    # ln /mnt/good /mnt/PRN
>    # ls /mnt
>    PRN
>    good
>    # rm /mnt/PRN
>    rm: cannot remove '/mnt/PRN': Invalid argument
> 
> Check the new name in ntfs_link() as well.
> 
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> On ntfs-next (edf49e2d1190). Tested in QEMU (arm64) on a volume made by
> mkntfs, mounted with windows_names: ln (link(2)) of a file, and
> linkat(2) of an O_TMPFILE file through /proc/self/fd, to eight names
> that the option refuses (PRN, con.txt, COM1, a:b, x|y, q?, "end." and a
> name with a trailing space), in the root directory and in a
> subdirectory, and to six names it allows.
> Without the option the same links work as before. Also on a kernel
> with KASAN and lockdep: no report.
> Not changed here: with windows_names, ntfs_unlink() and ntfs_rmdir()
> refuse to remove an existing file or directory that has such a name
> (made on a mount without the option, or by another driver).
> Found and written with the help of an AI coding assistant.
> 
>   fs/ntfs/namei.c | 6 ++++++
>   1 file changed, 6 insertions(+)
> 
> diff --git a/fs/ntfs/namei.c b/fs/ntfs/namei.c
> index ca2d3baefcfd..db283f6917cf 100644
> --- a/fs/ntfs/namei.c
> +++ b/fs/ntfs/namei.c
> @@ -1797,6 +1797,12 @@ static int ntfs_link(struct dentry *old_dentry, struct inode *dir,
>   		return -ENOMEM;
>   	}
>   
> +	err = ntfs_check_bad_windows_name(vol, uname, uname_len);
> +	if (err) {
> +		kmem_cache_free(ntfs_name_cache, uname);
> +		return err;
> +	}
> +
>   	ntfs_set_volume_flags(vol, VOLUME_IS_DIRTY);
>   
>   	ihold(vi);
> 
> base-commit: edf49e2d1190c50c0a1315cc1fc8171fee415648

Looks good to me, thanks.

Tested on ntfs-next with windows_names: link(2) and linkat(2) now fail
with EINVAL for names such as PRN and Con.txt, while names the option
allows still work; without the option nothing changes.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

