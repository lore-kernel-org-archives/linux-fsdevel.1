Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705417;
	b=J/W8aa6nz8486AESstFaKq0ypWHV9T/7oXf0+zYKkkZOYXzvcgTu+/9uaDnkD4lunIiw
	 9x96QATcEJFTqLzXwGrhemY/cLOsQWbxOJoeOZHsNyqaZ1m++EUTX/K7xr9TowaZv1CA+
	 dIvHuegMW32zgIuLwRIfHuKAQ01JzGSSy9wAGGCu3Zih9ZmDIOjgc4OHKxlM8swiZZ1RE
	 2hIEmX9S9cEEetSkYTsrwruWnx53iZNOaXQISDEYiYar1QmHwheId0uxPqYC4wE+pyB2x
	 CY7S/apZ2EuRS/QurC00Z/nbE7yaphaH01N8Oe/bw7JA5YxxM2HH4wVofMwVumaZvUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705417;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6ziNOkhow+uchJ5hu6GrKDhV+T/U8gdf9uyrgazifa4=;
	b=H8KACmYadDr81JQK8gfM4l2iRiH/6ddaG+3RFHAYVkIoncWnwG9i/5jvoisaIgXXFN49
	 9KiZ6xRi1afVMZwWxTY8XLpY9NfUk2zwvDhyPWhp0kfQH5pexBbcVPyMYHuuPxfCmdmG0
	 bdzHNt9YnOBc3H5JQvwPn0cXhHJO4qyODfCIvJAPgCLa7jInwxkl2sqTQM19Zj0R//tGh
	 ZWTxxhQN6UpWoZJY/ldqJW/6dF483o6Hjl0VByMeHAkSUfQ3LjWvV/+K7vE5xHOVm6Czt
	 f7FfoscVN4r6zEIV4CCU+tbZhIZGRy/jL5cu4zsh32gWfDPm9zdPPz4T+0JXs0Dl6Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VKLK2k+N;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995A8606A683
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 08:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995A8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VKLK2k+N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=6ziNOkhow+uchJ5hu6GrKDhV+T/U8gdf9uyrgazifa4=;
	b=VKLK2k+NbfA0LBDkP9aXGTf1brs561+gpSgZaBFRob1of+rbOld4aPl3+NTgel
	d/uMfyVhza4Q295QoHC6eCkiMO/K7CUG0hgq8Sc0HOKRAIgYuF08SHVFkDokbAPL
	l+EpYw8kK5f/M4UY/h4kJo8eQjN4mVSCEDiPSaIrIochA=
Message-ID: <c43f67ea-ef5c-44d8-964d-a2aee3635dbc@163.com>
Date: Thu, 31 Dec 2026 16:23:04 +0800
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
Subject: Re: [PATCH] exfat: support FS_IOC_GETFSUUID
To: Qijun Xie <xqjun0315@gmail.com>, linkinjeon@kernel.org,
 sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org
References: <20261231010216.255199-1-xqjun0315@gmail.com>
From: Chi Zhiling <chizhiling@163.com>
In-Reply-To: <20261231010216.255199-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PygvCgDHwX7oEDZruhQoPA--.64829S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrW3Gr43Jw48Xrykuw1xZrb_yoW8WF1DpF
	Z2ka9xJrWkXw17uw12qF48Jr1ru3sakF4UGF48Xr13Jr1kXr4S9FWUKFyjgayUXw1kCw4j
	qa1UuF97A39rWrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRaLvNUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC9wqmRGs2EOpalwAA31

On 12/31/26 9:02 AM, Qijun Xie wrote:
> FS_IOC_GETFSUUID returns ENOTTY on exFAT because the superblock UUID
> is not set. Use the volume serial number from the boot sector, which
> is also the identifier that libblkid reports as the filesystem UUID.
> 
> As on FAT, register the four bytes in on-disk order so the generic
> ioctl returns the same identifier regardless of host endianness.
> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Looks good to me:

Reviewed-by: Chi Zhiling <chizhiling@kylinos.cn>

> ---
> Tested on x86-64 under QEMU with lockdep. On seven exFAT images with
> 512 to 4096-byte sectors, FS_IOC_GETFSUUID on files and directories
> returned ENOTTY before the change and the four on-disk serial bytes
> afterwards. The cases included a zero serial and a volume with a
> Volume GUID entry. The result persisted across read-only remounts
> and fresh mounts, and statfs reported the same f_fsid as before.
> 
>   fs/exfat/super.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/fs/exfat/super.c b/fs/exfat/super.c
> index b6e826e4a..052f88e45 100644
> --- a/fs/exfat/super.c
> +++ b/fs/exfat/super.c
> @@ -565,6 +565,9 @@ static int exfat_read_boot_sector(struct super_block *sb)
>   	sb->s_maxbytes = min(MAX_LFS_FILESIZE,
>   			     exfat_cluster_to_bytes(sbi, (loff_t)EXFAT_MAX_NUM_CLUSTER));
>   
> +	super_set_uuid(sb, (const u8 *)&p_boot->vol_serial,
> +		       sizeof(p_boot->vol_serial));
> +
>   	/* check logical sector size */
>   	if (exfat_calibrate_blocksize(sb, 1 << p_boot->sect_size_bits))
>   		return -EIO;

