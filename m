Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456602;
	b=EVgJp5EM9mJCXX4+IEEzQ19WIHAZXHcRkn2e4L8reVAeOClW7A0VTHY+80NkalN2I+ze
	 P3rEiEx8tmuwflSMR6uPjqNeHaNZUz1yXvoXc6C1pGti4a5i3SlpGZQbfhiWHC9xPv5WG
	 dEBIpysVryss7z2mDmWgYVpRS34xlv7IODQlTnrZFX50x7aGFL+LTtqTxlRpRxqnOGXDP
	 d0/qTXZ1xX6mnVt8qwb7k3ChxRoifA8bqxItHz9fJy6mUKyq0CEGr8cK1VQKYuv8Toz8I
	 EhT8VIUx8IS4bYtNK1yeAPjywQ5wZp6qaP07bb/KouTdSAK3Ud2AvVFw49E4h1qBDsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456602;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ZzQ0FH1g/xGY4pt2y4Fh8uRMcJRbDCO/BRqbZoYzRC4=;
	b=cOcnUi1BrEIQXhZobUp+UUEFCnfddYHufx+oNsfbj7QIxGR3UQYnCBpRkFwDv2qIJWud
	 I+MEwBavlN5rO0B1L3pFQA3YrqdyAG3XBBlY3DFnLqgyB1K0JHy1JLJvDpXSXlyNn4M4B
	 bs4M1NpOD19OJaDhveheI4UUZIOGiUzETYo+S1y1R7cum+A0im7kDipDHpiKZ2WbdOXTc
	 y4o8xaC/CARtaLXZP88VNldpqqEo+I3IDV716rVsFdMbFLNpzgRljDS58rbk5Y6MkQI6Z
	 6yXVgrMWPwJObCvDPEsb7VCgMuPM/XNenU5J/9JFdioxgQaz0wtQeDkvpmAbfzbbiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b="Z3rE+2/F";
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=FDQ8AZXK;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FDC606A680;
	Sat,  5 Dec 2026 07:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83FDC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=Z3rE+2/F;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=FDQ8AZXK
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id 1827920BD280;
	Sat,  5 Dec 2026 16:43:20 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1796456600;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZzQ0FH1g/xGY4pt2y4Fh8uRMcJRbDCO/BRqbZoYzRC4=;
	b=Z3rE+2/FI++yQScql2btKU+1Q45rWMu7lgc+fh6AHZozx4cea6rO9RVbg4fDqzHOYTjyUp
	OuoA5BfNYbfmc98cGXfplbhppycsz2QHj3zmVLSBLqMUvXj6jfQeEvrn3dmxzpKCxw1MBM
	JjQ82NAW8WzyW9zQ0wWW56tML+0lbsn+QIR+JwzJG1vPNLQFobe9bYzn9zwTZE1gCDNyqo
	ZN+4ibM/J5xIy6XN4QxnPeh3yqYc08DKb2US6NaDxaoRWswfWSn3SpEZ1Vch3RnHlT6axp
	QkMCWFLHikIcpkw+zPiKIbPJytEiq8zwYkt+nsWTs3vrPMbZ3SOou52qQkKp7g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1796456600;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZzQ0FH1g/xGY4pt2y4Fh8uRMcJRbDCO/BRqbZoYzRC4=;
	b=FDQ8AZXKLA4O31iVlxJJS1mxDLyDR5zctvSEl5sjp8f5sBf+ney6rdhd/uAGaNXwYJnu4t
	gAo1LI9VYOJjQXCw==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 963BDE000AA;
	Sat, 05 Dec 2026 16:43:19 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 8917B2200167; Sat, 05 Dec 2026 16:43:19 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH v2 1/6] fat: add fat_new_inode()
In-Reply-To: <20261130-work-fat-tmpfile-v2-1-99af97d95683@kernel.org>
References: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
	<20261130-work-fat-tmpfile-v2-1-99af97d95683@kernel.org>
Date: Sat, 05 Dec 2026 16:43:19 +0900
Message-ID: <87ecbw2mw8.fsf@mail.parknet.co.jp>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Christian Brauner <brauner@kernel.org> writes:

> Move allocating and filling in the inode out of fat_build_inode() into
> fat_new_inode(). The O_TMPFILE support in the following patches needs
> an inode built the same way but without attaching it.
>
> No functional changes.
>
> Suggested-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

Thanks.

> ---
>  fs/fat/inode.c | 35 ++++++++++++++++++++++-------------
>  1 file changed, 22 insertions(+), 13 deletions(-)
>
> diff --git a/fs/fat/inode.c b/fs/fat/inode.c
> index 642e690632d83..25b9d8e3bb7de 100644
> --- a/fs/fat/inode.c
> +++ b/fs/fat/inode.c
> @@ -582,6 +582,26 @@ int fat_fill_inode(struct inode *inode, struct msdos_dir_entry *de)
>  	return 0;
>  }
>  
> +/* Build an inode from @de without attaching or hashing it. */
> +static struct inode *fat_new_inode(struct super_block *sb,
> +				   struct msdos_dir_entry *de)
> +{
> +	struct inode *inode;
> +	int err;
> +
> +	inode = new_inode(sb);
> +	if (!inode)
> +		return ERR_PTR(-ENOMEM);
> +	inode->i_ino = iunique(sb, MSDOS_ROOT_INO);
> +	inode_set_iversion(inode, 1);
> +	err = fat_fill_inode(inode, de);
> +	if (err) {
> +		iput(inode);
> +		return ERR_PTR(err);
> +	}
> +	return inode;
> +}
> +
>  static inline void fat_lock_build_inode(struct msdos_sb_info *sbi)
>  {
>  	if (sbi->options.nfs == FAT_NFS_NOSTALE_RO)
> @@ -598,25 +618,14 @@ struct inode *fat_build_inode(struct super_block *sb,
>  			struct msdos_dir_entry *de, loff_t i_pos)
>  {
>  	struct inode *inode;
> -	int err;
>  
>  	fat_lock_build_inode(MSDOS_SB(sb));
>  	inode = fat_iget(sb, i_pos);
>  	if (inode)
>  		goto out;
> -	inode = new_inode(sb);
> -	if (!inode) {
> -		inode = ERR_PTR(-ENOMEM);
> -		goto out;
> -	}
> -	inode->i_ino = iunique(sb, MSDOS_ROOT_INO);
> -	inode_set_iversion(inode, 1);
> -	err = fat_fill_inode(inode, de);
> -	if (err) {
> -		iput(inode);
> -		inode = ERR_PTR(err);
> +	inode = fat_new_inode(sb, de);
> +	if (IS_ERR(inode))
>  		goto out;
> -	}
>  	fat_attach(inode, i_pos);
>  	insert_inode_hash(inode);
>  out:

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
