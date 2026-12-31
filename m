Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706198;
	b=vuAxoxJwIDIg58azs4aY4EoWKWPrW8kZZGe5VT6rAyGsikkwO85kDe+o95cwn2FITEjV
	 mWNl8/nWQkF+5l45oNWHDFTQhLf7jVhrJWuaqXzSSU/evokX2YuXGVDWk8V2kL8bQbBgc
	 4G3pmYkO7gkaKnwZo9B4dssRJfReuwXHNQSu0Qcaerm8YIruPibGEESe/OIp/lIqz5LIQ
	 z8VK+e0x6lkGbX9yLr+2gMiI4Me+a6q/DxNlj75ShOWu5EVr1io34ElwGaLASlObzlGIk
	 IBR1tgWjf/3jshxQnjpnUDhXFkZZy/GRNP5HBBo3OoiiYSr65mkn0phhsu1zMh7YWGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706198;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=BMqCwuKbkiMzFZmx7dSicrsIihUxYvIka/pUFDJJFsY=;
	b=nwl+AyiAfHrz7PKbzGZtssBoUxcBk/OMHWExv33YT7NfAY6oS6mXn2zSdI41KNlcSC09
	 Nd6UCpAODU9KegYFGK42ZyWWcXqZpgz9WyNyb/LkOtWWQKz+Jf52JRiqTKDervFGbeGFE
	 60JtTiwupErrmUcl/b7Ddss1drGshtsA9VoABHbb5JL5DXRlaD3MsmiEvy5PeD/hbtBHu
	 kfE25YK5MPiCNSeuoYYJguGmxWyhLSZyt2P9erl6mGTmWTeaptUcmrrLmza2QLy1JYoDk
	 OS7gh8z+m6SQgmyFyKJ3b25CqKgMGkGciu68FoPT3ci8VETMKvA/+B1h/wJhBRhHDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sz8DJCNY;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5389606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 31 Dec 2026 08:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5389606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sz8DJCNY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=BMqCwuKbkiMzFZmx7dSicrsIihUxYvIka/pUFDJJFsY=;
	b=Sz8DJCNYo8e+n1dgUg2gQFQDZD06yu1SzWGRbtP9a4LCdUkreArYYxtS1ie0nK
	Se1IMhRlDrL75xEybhoRjRvxzA4mnAy7MTcFeY8UUs7HBEz2ZA+5JNZevReIFc6p
	WCaejH43+izrELiK/x05T7WkOdqIaf0QyhoJRXyD9lhCg=
Message-ID: <e3fc019f-14e8-4d16-b92a-6c47fcb183f0@163.com>
Date: Thu, 31 Dec 2026 16:36:10 +0800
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
Subject: Re: [PATCH] exfat: report which option cannot be changed on remount
To: Qijun Xie <xqjun0315@gmail.com>, linkinjeon@kernel.org,
 sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org
References: <20261231010213.255074-1-xqjun0315@gmail.com>
From: Chi Zhiling <chizhiling@163.com>
In-Reply-To: <20261231010213.255074-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:QCgvCgD3X7j6EzZrt4nROw--.60955S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJw1fCFWUJF4Uuw1rtryUtrb_yoWrXr1Dpr
	ZxK34DGr18t3WfuFs3WF48Wa4Sv3s7A3WrAF92qw4kA3sFk3WUK398try5Wa47uFWSkr12
	qF4rKF4YgwsFkFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2JPiUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC9xtrCWs2E-uMwgAA31

On 12/31/26 9:02 AM, Qijun Xie wrote:
> When a remount tries to change a setting cached in inodes or dentries,
> exfat_reconfigure() returns -EINVAL without identifying the setting.
> For example, a caller that passes both errors=continue and a different
> uid gets no indication from the fspick() file descriptor that uid is
> the problem.
> 
> Return the name of the first changed setting from the existing checks
> and report it through invalfc(). Keep the comparison order and report
> the effective mask (fmask or dmask) when umask changes both. The legacy
> mount(2) path gets the same diagnostic in the kernel log.
> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Looks good to me:

Reviewed-by: Chi Zhiling <chizhiling@kylinos.cn>

> ---
> Tested on x86-64 under QEMU with lockdep on exFAT volumes with 512-byte
> and 4096-byte sectors. Checked all nine fixed settings via fspick() and
> fsconfig(), including mixed options and umask. Rejected changes still
> returned EINVAL, with a diagnostic readable from the context fd. Also
> checked unchanged settings, changes to errors= and legacy mount(2).
> 
>   fs/exfat/super.c | 44 +++++++++++++++++++++++++++++---------------
>   1 file changed, 29 insertions(+), 15 deletions(-)
> 
> diff --git a/fs/exfat/super.c b/fs/exfat/super.c
> index b6e826e4a..b440a8706 100644
> --- a/fs/exfat/super.c
> +++ b/fs/exfat/super.c
> @@ -789,6 +789,31 @@ static void exfat_free(struct fs_context *fc)
>   		exfat_free_sbi(sbi);
>   }
>   
> +/* Settings cached in inodes or dentries cannot change on remount. */
> +static const char *exfat_changed_fixed_option(const struct exfat_mount_options *old,
> +					      const struct exfat_mount_options *new)
> +{
> +	if (new->iocharset && strcmp(new->iocharset, old->iocharset))
> +		return "iocharset";
> +	if (new->keep_last_dots != old->keep_last_dots)
> +		return "keep_last_dots";
> +	if (new->sys_tz != old->sys_tz)
> +		return "sys_tz";
> +	if (new->time_offset != old->time_offset)
> +		return "time_offset";
> +	if (!uid_eq(new->fs_uid, old->fs_uid))
> +		return "uid";
> +	if (!gid_eq(new->fs_gid, old->fs_gid))
> +		return "gid";
> +	if (new->fs_fmask != old->fs_fmask)
> +		return "fmask";
> +	if (new->fs_dmask != old->fs_dmask)
> +		return "dmask";
> +	if (new->allow_utime != old->allow_utime)
> +		return "allow_utime";
> +	return NULL;
> +}
> +
>   static int exfat_reconfigure(struct fs_context *fc)
>   {
>   	struct super_block *sb = fc->root->d_sb;
> @@ -796,6 +821,7 @@ static int exfat_reconfigure(struct fs_context *fc)
>   	struct exfat_sb_info *sbi = EXFAT_SB(sb);
>   	struct exfat_mount_options *new_opts = &remount_sbi->options;
>   	struct exfat_mount_options *cur_opts = &sbi->options;
> +	const char *opt;
>   
>   	fc->sb_flags |= SB_NODIRATIME;
>   
> @@ -808,21 +834,9 @@ static int exfat_reconfigure(struct fs_context *fc)
>   		mutex_unlock(&sbi->s_lock);
>   	}
>   
> -	/*
> -	 * Since the old settings of these mount options are cached in
> -	 * inodes or dentries, they cannot be modified dynamically.
> -	 */
> -	if ((new_opts->iocharset &&
> -	     strcmp(new_opts->iocharset, cur_opts->iocharset)) ||
> -	    new_opts->keep_last_dots != cur_opts->keep_last_dots ||
> -	    new_opts->sys_tz != cur_opts->sys_tz ||
> -	    new_opts->time_offset != cur_opts->time_offset ||
> -	    !uid_eq(new_opts->fs_uid, cur_opts->fs_uid) ||
> -	    !gid_eq(new_opts->fs_gid, cur_opts->fs_gid) ||
> -	    new_opts->fs_fmask != cur_opts->fs_fmask ||
> -	    new_opts->fs_dmask != cur_opts->fs_dmask ||
> -	    new_opts->allow_utime != cur_opts->allow_utime)
> -		return -EINVAL;
> +	opt = exfat_changed_fixed_option(cur_opts, new_opts);
> +	if (opt)
> +		return invalfc(fc, "Cannot change %s on remount", opt);
>   
>   	/* A shutdown turned discard off for good. */
>   	if (exfat_forced_shutdown(sb))

