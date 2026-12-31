Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732501;
	b=oAfKAk5PSzKXItcj0657soHxFzFplTb+FTpGOj4V44aVKDlhhx3OlV32r22Jdw9td4Av
	 BJHU73PxOarsP8Nvk80/U+Z0rvLNDgBsyMiPBeTffQfvHTalHLJw0pAOECDKGijIqo1TP
	 0Hc4Aim0Tjot1QBlNxKOUC5qYIYcENGrQetn3f4JO0kzLTawvDxaY7GoDeyQzehPuYsPr
	 0KeCtFOphFC10rIy3elga2ypTvzfwcseWg1McFyBXf+7El3oyJbeAVok8lkhTWhL8XkhQ
	 jouD4hloVPUhPyHpqZlfhpqgg3KEqB719iXzw2IhR3BSBG+TbzDiZQK23IHSLHcYzFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732501;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=YB6/BLrOQm63FidNnj5Ju9yEImQWpZpySpS9xVwO/wU=;
	b=H9ji4OJINDFVArokJCL8oO74QtQFv6i0xGJRIFW8YXydBilKeQv9e0W8fMjOFFrebNba
	 60Y/Viy+/YA2q37cxAuh7H/TfR7aUX6Y+4RP0CBweAg0PZ0yuYFYCA8YZ22I6H8uasIjV
	 msIO6fGRQeXmld8uadCwi5LfNZzJVvPcyvUfqGjxC/AZgQtiMhJ5dLkls42U+czyI4Cdo
	 z02m7C/Uu+5iHfWps/jhkzp+UN6HEyvqQULRyJneKQ8aXiygZ4CLEHr6TF/92vx2zKCpP
	 ij+rTVcMy7yNeEdUM5Mb8x0A+Q/TbSaWdP2ZDjfaezxRBi7SVtJg3iuH/JHkwxJIOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TfjzCakA;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF66A606A31F;
	Thu, 31 Dec 2026 15:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF66A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TfjzCakA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=YB6/BLrOQm63FidNnj5Ju9yEImQWpZpySpS9xVwO/wU=;
	b=TfjzCakAMM3gp2EDBFd3+/JlCM/yNdQssVd3xuOEv0dnr71M6i6o3j+aBgJRPk
	WT8uJoGvvvtGhv3BRAQdNai0d2r6HZ+PavxpTL1RC3J5W5OOHywlixiUbfhUeQ5d
	a0aKOZ1qW83SXsyfKK2OE2ZPp/rK2Zk3Fx+VShlR7b6tY=
Received: from [IPV6:2409:8900:18f3:2b99:3282:e4e3:38b8:c191] (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDXX9a5ejZri94rSA--.24307S2;
	Thu, 31 Dec 2026 23:54:35 +0800 (CST)
Message-ID: <59483c51-9e70-4167-b37f-483ff4fd46c9@163.com>
Date: Thu, 31 Dec 2026 23:54:32 +0800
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
Subject: Re: [PATCH] ntfs: refuse to set REPARSE_POINT via system.ntfs_attrib
To: dontbalabala@gmail.com, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <6b366992.afee3263.5784d.7508@mx.google.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <6b366992.afee3263.5784d.7508@mx.google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXX9a5ejZri94rSA--.24307S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF4DZF17tF1ruF48Cr1DAwb_yoWrZw1Dpr
	ZrKF9Ykw4DC34Ikwn2yw12qayF9r1xCr4UC34rWrWSy3ZIqr1xK34rKw4qgrnFyrWUAr10
	vrn8WrWDXrWqv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR-18dUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Rs1AGs2ersgRgAA39



在 2026/12/31 22:41, dontbalabala@gmail.com 写道:
> From: Minghui.Qi <dontbalabala@gmail.com>
> Subject: [PATCH] ntfs: refuse to set REPARSE_POINT via system.ntfs_attrib
> 
> ntfs_setxattr() copies every bit of the 4-byte system.ntfs_attrib value
> into ni->flags.  The only guard, ntfs_validate_fattr(), protects the
> SPARSE_FILE and REPARSE_POINT bits of WOF-compressed files; for every
> other inode any value is accepted, whether or not the driver can honour
> it.
> 
> FILE_ATTRIBUTE_REPARSE_POINT is the one bit that makes the inode
> unusable: the xattr cannot create a $REPARSE_POINT attribute, so once
> the bit is set without one, ntfs_read_locked_inode() calls
> ntfs_parse_reparse(), which fails with -ENOENT, and the inode is marked
> bad on every later mount (dmesg, prefixes dropped):
> 
>      ntfs_parse_reparse(): Failed to read reparse point: -2.
>      ntfs_read_locked_inode(): Failed with error code -2.  Marking corrupt inode 0x24 as bad.  Run chkdsk.
>      ntfs_lookup(): ntfs_iget(0x24) failed with error code -2.
> 
> The inode is then gone from the namespace for everybody, including its
> owner, who would need a path lookup to clear the flag again.  Nothing
> else is wrong with the image, and the volume is left marked dirty
> because the failed lookups still write to it.  Applied to a directory,
> the whole subtree disappears.
> 
> Setting the flag needs no privilege beyond being allowed to set an xattr
> on the inode: the write returns success and has no visible effect until
> the next mount, so the owner of a file or directory can do this by
> accident as well as on purpose.  Since commit 3df6ace0bfe0 ("ntfs:
> require ownership for system xattr changes") only the owner can reach
> the handler; before that commit any user could do this to any inode of
> the volume.
> 
> Refuse the change instead: setting FILE_ATTRIBUTE_REPARSE_POINT on an
> inode that does not have it already fails with -EINVAL.  Clearing the
> bit on an inode that has it stays allowed, so an inode with a real
> reparse point can still be turned back into a plain one.
> 
> Reproducer (v7.4-rc7, unprivileged user 1000 on its own files;
> ntfs_setxattr()'s handling of system.ntfs_attrib is unchanged on today's
> mainline and ntfs-next apart from the ownership check):
> 
>    # mkdir D; chown 1000 D    (then as user 1000)
>    mkdir D/sub; echo hello > D/g
>    # little-endian values: 0x10 DIRECTORY, 0x20 ARCHIVE, 0x400 REPARSE_POINT
>    setfattr -n system.ntfs_attrib -v 0x10040000 D/sub
>    setfattr -n system.ntfs_attrib -v 0x20040000 D/g
>    ls D/sub D/g                # still there
>    # umount and mount again: both gone, dmesg as quoted above
> 
> AI assistance: this bug was found by an AI coding assistant (GLM 5.4 model)
> auditing fs/ntfs/ea.c; the reproducer was run and the fix was built and
> boot-tested in QEMU with KASAN by the same tools. The fix was verified with
> the reproducer on v7.4-rc7; the code paths are unchanged on current
> mainline and ntfs-next apart from the ownership check.
> 
> Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
> Signed-off-by: Minghui.Qi <dontbalabala@gmail.com>
> ---
>   fs/ntfs/ea.c | 11 +++++++++++
>   1 file changed, 11 insertions(+)
> 
> diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
> index 68397b2..16b5f66 100644
> --- a/fs/ntfs/ea.c
> +++ b/fs/ntfs/ea.c
> @@ -898,6 +898,17 @@ static int ntfs_validate_fattr(struct ntfs_inode *ni, __le32 fattr)
>   	if (NInoWofCompressed(ni) && ((ni->flags ^ fattr) & wof_flags))
>   		return -EPERM;
>   
> +	/*
> +	 * The driver cannot create a $REPARSE_POINT attribute, so the flag can
> +	 * only be set on an inode that already is a reparse point.  Without the
> +	 * attribute ntfs_read_locked_inode() treats the inode as corrupt and
> +	 * every lookup of it fails with -ENOENT from the next mount on,
> +	 * including the lookup needed to clear the flag again.
> +	 */
> +	if ((fattr & FILE_ATTR_REPARSE_POINT) &&
> +	    !(ni->flags & FILE_ATTR_REPARSE_POINT))
> +		return -EINVAL;

Hi Minghui,
    Clearing the bit leaves the same kind of inode behind: the
$REPARSE_POINT attribute and the $Extend/$Reparse entry stay, and
ntfs_delete_reparse_index() returns early once the flag is gone.  A WSL
FIFO that had the bit cleared through this xattr comes back after a
remount with i_mode 0110644, S_IFIFO | S_IFREG, on ntfs-next and with
this patch.
    Could the check refuse both directions,(ni->flags ^ fattr) & 
FILE_ATTR_REPARSE_POINT, like the WOF one above?

Thanks,
Baolin
> +
>   	return 0;
>   }
>   

