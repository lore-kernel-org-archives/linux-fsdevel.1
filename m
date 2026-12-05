Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.171.160.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456615;
	b=LCaZEHlQ6I+MB2CWh+VV64UJANJIKuapxBdheR0I6OipU1Go70YPgZP0vFq+FAglTckn
	 GDKPVWlusZ1WP8aqrf/RN8uEUx2e95LLgLYJMFXVUHeNPVLl19W+EXaIpQF7Ok9llro02
	 brJ7SnyntrU/MyY1y4ypgh2dgkT+4wlJaUPv1egvZ1tR8qcogDLmCPD6GKfJoweEM4uqK
	 UwVwAAQkVfa99TZtSgrfAc8z811sgGKth+b3Dd0IiATuXYIlxh6QPFKaulB5j/zOr7bug
	 DopYQaqwsaMC8VtIavROHmbUfvLRCYFxuj1IvqNwRY5GdahdnjAcAPWD/Yrkmy8RLaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456615;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=eQb9KdWxeuAg1k5NU9aDimmJqnm2KEDZQR8NvuN0Xi8=;
	b=q5dxtUTMKfOrWTwwlMOEocnK0ZMmGBrvQDZdoz+W4xlSaOi6+ZAlitbJ4clmX7gDGd74
	 /OTdGgOgLtJZ3nsPCOs8c9aRV/WT/tXOeItbZGc1+xIKhBPy7SOe/cyizivquWb01PvgE
	 YPwW/tydBKCVGvUWZejwchkqc+rSjyKV8gXs9BSR7YUxuao3LNL5iVL+aGBz6jLYgY7uA
	 U8LFhvfS83UZonZq1BmFfuC/8WibAvZzQDS1vUiL+2TTS0pG0ptCRTBrIl9EuIrSppkRE
	 NrpMdtdaXHOpgUqkUguOuzczV7/QRQgFp69AM0qZYXLvAZxl7Zil8Q6CsdK0amFITjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.parknet.co.jp;
	spf=pass smtp.mailfrom=parknet.co.jp;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=5NMgQIv8;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=6+RVjdZ9;
	arc=none smtp.remote-ip=210.171.160.6
Received: from mail.parknet.co.jp (mail.parknet.co.jp [210.171.160.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7990D606A322;
	Sat,  5 Dec 2026 07:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7990D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parknet.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=parknet.co.jp header.i=@parknet.co.jp header.a=rsa-sha256 header.s=20250114 header.b=5NMgQIv8;
	dkim=pass header.d=parknet.co.jp header.i=@parknet.co.jp header.a=ed25519-sha256 header.s=20250114-ed25519 header.b=6+RVjdZ9
Received: from ibmpc.myhome.or.jp (server.parknet.ne.jp [210.171.168.39])
	by mail.parknet.co.jp (Postfix) with ESMTPSA id EC85320BD280;
	Sat,  5 Dec 2026 16:43:32 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114; t=1796456612;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eQb9KdWxeuAg1k5NU9aDimmJqnm2KEDZQR8NvuN0Xi8=;
	b=5NMgQIv8lZe2wDS6VX/J1CiyCraPBW8UxurRD6oMZ+7Qw07+0YdZWAw993yYwccTA3uXTL
	KrNs4DMbgbTF4sRaRMHDgK7SZ5MjfwUSfIGnXrHvMExlL43vZqTVKrqknxfDqDNpUxjY02
	E9ScNtuXK7eCJxDYcCMqJU+5YVkhDxpW7s/VvXWQwKQu6GIfeLcs1fU4hpWHMLD813bp5t
	WcFGLChtQTJXxP/hSOwS9fYy2qwUoEp5yYrnOzuuo68Kphu7tc14CC0sT9cs4ki29Ry/E7
	CtkMeEL3+oTByXrzOvu8cakX9GxibxaB78N2zegsnOUbpN+vVeG3kmzevxgx3Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=parknet.co.jp;
	s=20250114-ed25519; t=1796456612;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eQb9KdWxeuAg1k5NU9aDimmJqnm2KEDZQR8NvuN0Xi8=;
	b=6+RVjdZ9hdcc0DQdBhPISpfgQMMKJHC/IKg13iKLstvZhAtwRsinCXXZ2oYiv94U+uGxlo
	yecR0cLojp20bDBg==
Received: from devron.myhome.or.jp (devron.myhome.or.jp [192.168.0.3])
	by ibmpc.myhome.or.jp (Postfix) with ESMTPS id 7BFDBE000AA;
	Sat, 05 Dec 2026 16:43:32 +0900 (JST)
Received: by devron.myhome.or.jp (Postfix, from userid 1000)
	id 6F8252200167; Sat, 05 Dec 2026 16:43:32 +0900 (JST)
From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] fat: add msdos_format_new_name()
In-Reply-To: <20261130-work-fat-tmpfile-v2-2-99af97d95683@kernel.org>
References: <20261130-work-fat-tmpfile-v2-0-99af97d95683@kernel.org>
	<20261130-work-fat-tmpfile-v2-2-99af97d95683@kernel.org>
Date: Sat, 05 Dec 2026 16:43:32 +0900
Message-ID: <87a4mk2mvv.fsf@mail.parknet.co.jp>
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

> msdos_create() and msdos_mkdir() both format the new name, figure out
> whether it's hidden and refuse it if it clashes with an existing entry
> because of foo vs. .foo. Move that into msdos_format_new_name(). The
> msdos O_TMPFILE support in the following patches uses it as well.
>
> No functional changes.
>
> Suggested-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Acked-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>

Thanks.

> ---
>  fs/fat/namei_msdos.c | 40 ++++++++++++++++++++++------------------
>  1 file changed, 22 insertions(+), 18 deletions(-)
>
> diff --git a/fs/fat/namei_msdos.c b/fs/fat/namei_msdos.c
> index 5a43d042eb01f..36e6a14f1b134 100644
> --- a/fs/fat/namei_msdos.c
> +++ b/fs/fat/namei_msdos.c
> @@ -262,6 +262,26 @@ static int msdos_add_entry(struct inode *dir, const unsigned char *name,
>  	return 0;
>  }
>  
> +/***** Formats the name of a new entry. Rejects foo vs. .foo clashes. */
> +static int msdos_format_new_name(struct inode *dir, struct dentry *dentry,
> +				 unsigned char *msdos_name, int *is_hid)
> +{
> +	struct fat_slot_info sinfo;
> +	int err;
> +
> +	err = msdos_format_name(dentry->d_name.name, dentry->d_name.len,
> +				msdos_name, &MSDOS_SB(dir->i_sb)->options);
> +	if (err)
> +		return err;
> +	*is_hid = (dentry->d_name.name[0] == '.') && (msdos_name[0] != '.');
> +	/* Have to do it due to foo vs. .foo conflicts */
> +	if (!fat_scan(dir, msdos_name, &sinfo)) {
> +		brelse(sinfo.bh);
> +		return -EINVAL;
> +	}
> +	return 0;
> +}
> +
>  /***** Create a file */
>  static int msdos_create(const struct mnt_idmap *idmap, struct inode *dir,
>  			struct dentry *dentry, umode_t mode)
> @@ -275,17 +295,9 @@ static int msdos_create(const struct mnt_idmap *idmap, struct inode *dir,
>  
>  	mutex_lock(&MSDOS_SB(sb)->s_lock);
>  
> -	err = msdos_format_name(dentry->d_name.name, dentry->d_name.len,
> -				msdos_name, &MSDOS_SB(sb)->options);
> +	err = msdos_format_new_name(dir, dentry, msdos_name, &is_hid);
>  	if (err)
>  		goto out;
> -	is_hid = (dentry->d_name.name[0] == '.') && (msdos_name[0] != '.');
> -	/* Have to do it due to foo vs. .foo conflicts */
> -	if (!fat_scan(dir, msdos_name, &sinfo)) {
> -		brelse(sinfo.bh);
> -		err = -EINVAL;
> -		goto out;
> -	}
>  
>  	ts = current_time(dir);
>  	err = msdos_add_entry(dir, msdos_name, 0, is_hid, 0, &ts, &sinfo);
> @@ -358,17 +370,9 @@ static struct dentry *msdos_mkdir(const struct mnt_idmap *idmap, struct inode *d
>  
>  	mutex_lock(&MSDOS_SB(sb)->s_lock);
>  
> -	err = msdos_format_name(dentry->d_name.name, dentry->d_name.len,
> -				msdos_name, &MSDOS_SB(sb)->options);
> +	err = msdos_format_new_name(dir, dentry, msdos_name, &is_hid);
>  	if (err)
>  		goto out;
> -	is_hid = (dentry->d_name.name[0] == '.') && (msdos_name[0] != '.');
> -	/* foo vs .foo situation */
> -	if (!fat_scan(dir, msdos_name, &sinfo)) {
> -		brelse(sinfo.bh);
> -		err = -EINVAL;
> -		goto out;
> -	}
>  
>  	ts = current_time(dir);
>  	cluster = fat_alloc_new_dir(dir, &ts);

-- 
OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
