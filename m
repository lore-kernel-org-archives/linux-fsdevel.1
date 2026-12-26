Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297657;
	b=MWdm+Y9jz8yUviXxR08L3UjEXBmKXYlfLm1jF2bhjyrnFd1EmBx77WpNx6YYKauTJgAB
	 C1D+9xC7vddWM7SApflt0JUC20d5wPXRg2BnM2j/GajSFlUCqA77psNSxJzwwMiL+hTby
	 Woqs2eFjAokAyegQ9P6aBefh/ecK2fzWqWVa7TsaGEjmxwlVRRmyqU3oIzvFktAQlW1I/
	 xdJ4bW0Ue+5jSsgNPd3v8VCiaQFPbyZ1n1PH4i7GLjxmpvOTwrKdkpC17Mj4RE3pvwxpv
	 zo4o275gLh0aKpjzPoEdjaPdMFROzH2Z5ozJyF7jauoG9iNX9RtMc03ZK4YJPWxqA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iBmkpbqsbwX86pbiLpth+Bawy/nCQ1rbI9UhWdOPsN8=;
	b=VFcO4W1S8SObsy3me5kdL/QES2SxUWrrx01w1qJ08S4jEG5ao3I2J3U8eGpbyldXRmtf
	 gP1arS6++1dA2C/2DyugAcb5Hk3YqrcKl69y2epPwwj7dR1LGaHHg+17i8mO0Os07dBbY
	 TNCAuhtyxyk4Un1FvwS674JrghqISgwTyrBuVYASf/kp5xeHJ5W12ZZbQH2mWLfIevjKa
	 QkIyKc3bT+z5URDfjtsNWYUkxgWBWno4L5BRxPcqx5i0SLOQ9RpbbVpOfSUpcTGfAVSz7
	 id4xOZuv4GqPWNHNza9/0ZAixB1R0EBLvyD396d97Dfc4BQCLqw2XHiRRCgBdh5EL1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyLtZz46;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44113606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 15:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44113606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyLtZz46
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5086521eec.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 26 Dec 2026 07:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798297655; x=1798902455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBmkpbqsbwX86pbiLpth+Bawy/nCQ1rbI9UhWdOPsN8=;
        b=KyLtZz46vDUFXNu7I69TUXLGP31vrrr7NhV7mTrpI5wLnFjmgDhJF+vsOYQUSIukhO
         CCETsTNWyZo3liKxLwyzq1Y057uMf7FqmnRAl1EaPPG5LyMVHjdee2JIBtio6fC5K3VE
         9AdEVXsjbn3QWwCYSnFVNcTn7z1RxMQVWrP14RZVWmf/1wFPg1Q02KmBeuVyPfmna0t7
         iSsF2HMHU4BqNvMsASuF6t1j20BYbR/AS5kOYRt6KHPvFGhSje1PGeHCi6S7E4FDv/sL
         6u/e9cZmDcGdfRYnUOf9mSfcUMarv24hAmZo7GFZjX/5McNFMsNbRIRtl5AuKjf9E72X
         1WiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297655; x=1798902455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBmkpbqsbwX86pbiLpth+Bawy/nCQ1rbI9UhWdOPsN8=;
        b=DmTQTj4mzZD184EvHf2op7rYzYa5tKaRf6BMijHopd4vl4Iib1p9akdPSk7QfkZj1A
         SrjF1AZbNCH6BRhaf0asD9TzWA2I8+g3z6DkR2FsCtpI5L0sRQTm/wPTNfjjXbr+3X60
         Eu7IZ8wOUS0lmmPaffPjDW/2+wNLujnCceSAPPiK5HC5ubOFegsnTp9UsDdCWfrh4Fq1
         Jf8UDmZ5VKTinlO/q+o727G8jymLr7uFf8LqLHMVi/vPCR71MRhKcS3ZbgMasDuO/g1W
         zJSXhhgSpmBjv6SW/Aq64QM5wTVS1v+9eM3IZ4j4P9tFo4x/JVJZXk80fVe0l0dJzcPc
         KVBg==
X-Forwarded-Encrypted: i=1; AL+hErH3sVO8BZ0UEtG+vDk5amHINVwmqarcyvqlocxjRSSGLa15/zNVtS+FEV+HZfDo92KvsCGdV4M+bbbcM8bn@vger.kernel.org
X-Gm-Message-State: AB4q+uHhO+rqdi+KP90jwl21mzCcAyldbjx0KFedOVWY8XA7DpbtWjbw
	95vvNu4b4xE2UWH8pevCCsPCz5EwPmxeGinvGGUgTHjUQPQCeWFrqh6P
X-Gm-Gg: AZFdTZcR85/YejbVrhR/JwVjr4D7VrteUwd9lfqPmi2rdwFtgaAH2AGWN+PaRWFmUeY
	+/bTHqZXHVYp8JB5aM/PD8cGiaqJd943eojdyqo7012gIORXt1Q9P+X+geTqxst2K9FVg7CViP9
	tohp6qY3pN2nokac0uacpqKmCJok0GanX3RLLbVmplGhuvnQ3InFTUhJzrEvDRMwWsRgKHQMFFP
	IW0eSndDWfwnLy0NFyIJOlN+7fE+DTLicIDJOOPmAqel4di9FZbIybfK/CPoH91luL9D6pY1kNT
	pB2BltrGXxt7xkgrcsw0pSLFq6ipn34e5+dzKNdpyGj9EIrzMy5qwYjY1jBQ/I1dc/1bip+dDlq
	AkdzhhyxGNv1XOTrk30nciFIfuStBp740yV9FP6BtTgtM08fcK1c+5F19IZJsna+zBsMGyAc1AG
	pk9j/FGbCj++nPQE6rRugljxsSy+LiV2YXOWpBhXiHzOTkLuZWiu8tN84+B6C8j4Z9fYWuDpyRP
	rgk7gPfIijdzvNSv509g0pelFsduWAFBcTA4OzePiFaKWbTkqao1PUVIweyhLUNZxQr3Z0n25b4
	OeqzQWhg9C5XTTM38ehDq/N/z93hb8ood2FE6EkYcDNwLvdI629WURU6YSVIR76mS8+NB+nGtCx
	kvSvVDUjcQpUfoWcPs8QNIPr1QBRtAN52ItjxBtU3MNQZJfOA6v3/jV4sWIxLyAYdozU=
X-Received: by 2002:a05:693c:69c1:b0:38d:233d:423b with SMTP id 5a478bee46e88-38d233d474amr7004348eec.7.1798297655059;
        Sat, 26 Dec 2026 07:07:35 -0800 (PST)
Received: from gmail.com ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm18632353eec.9.2026.12.26.07.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:07:34 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	rcu@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 2/2] fs: overlap the grace periods of the freeze levels
Date: Sat, 26 Dec 2026 23:07:24 +0800
Message-ID: <20261226150725.1539216-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-feat-freeze-gp-v1-2-8d918c36ad7f@linux.dev>
References: 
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

On Mon, 14 Dec 2026 07:40:44 -0500 Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> freeze_super() blocks the three sb_writers levels in turn: new writes,
> then page faults, then, after syncing the filesystem, internal writers.
> Each sb_wait_write() takes a percpu_rw_semaphore for writing, whose
> rcu_sync_enter() waits for an RCU grace period before the semaphore can
> be taken.
> 
> The three grace periods are independent but elapse back to back, so
> they make up most of the time it takes to freeze an idle filesystem.
> 
> Start the grace periods of the page fault and internal levels with
> rcu_sync_enter_nowait() before blocking writes, so that they elapse
> while freeze_super() waits for the first level and syncs the
> filesystem. Readers of those levels take their slow path from then on,
> and the extra rcu_sync references are dropped once each level is held
> or the freeze fails.
> 
> On a 32-vCPU VM, freezing an idle filesystem on a 1 GiB null_blk disk
> one second after a small write, booting each kernel three times
> alternately, median of the per-boot medians of 15 freezes, range of the
> per-boot medians in parentheses:
> 
>   filesystem  before (ms)          after (ms)           change
>   ext4        30.20 (29.38-30.94)  14.99 (14.86-15.70)    -50%

I saw a speedup on idle ext4 too, but with rcupdate.rcu_expedited=1
it actually got slower here.

I timed FIFREEZE on a RAM disk in a 2-vCPU QEMU TCG guest
(v7.4-rc7, HZ=250). Median of three per-boot medians, 25 freezes
per boot:

                            before      after
  rcupdate.rcu_expedited=0  29.79 ms    20.55 ms
  rcupdate.rcu_expedited=1   1.42 ms    15.81 ms

Given aaca360ebb04 ("rcu: Enable RCU callbacks to benefit from
expedited grace periods"), I was curious how often the PAGEFAULT
callback would catch the expedited GP for WRITE.

In a separate run, it was queued before that GP started in all
75 freezes, but in 73 of them it got its GP sequence numbers too
late and ended up waiting for a normal GP.

The median time spent in sb_wait_write(sb, SB_FREEZE_PAGEFAULT)
alone was about 14 ms.

I wonder how much of this is down to TCG. Do you see anything
similar on your 32-vCPU VM?

Thanks,
Kunwu

>   xfs         31.78 (30.44-31.96)  16.00 (15.40-16.54)    -50%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  fs/super.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 
> diff --git a/fs/super.c b/fs/super.c
> index c5a0658f7aaf3..1c417bd94c5a1 100644
> --- a/fs/super.c
> +++ b/fs/super.c
> @@ -2000,6 +2000,17 @@ static void lockdep_sb_freeze_acquire(struct super_block *sb)
>  		percpu_rwsem_acquire(sb->s_writers.rw_sem + level, 0, _THIS_IP_);
>  }
>  
> +/* Start the grace period that sb_wait_write() at @level will need */
> +static void sb_prepare_write(struct super_block *sb, int level)
> +{
> +	rcu_sync_enter_nowait(&sb->s_writers.rw_sem[level - 1].rss);
> +}
> +
> +static void sb_unprepare_write(struct super_block *sb, int level)
> +{
> +	rcu_sync_exit(&sb->s_writers.rw_sem[level - 1].rss);
> +}
> +
>  static void sb_freeze_unlock(struct super_block *sb, int level)
>  {
>  	for (level--; level >= 0; level--)
> @@ -2238,16 +2249,21 @@ int freeze_super(struct super_block *sb, enum freeze_holder who, const void *fre
>  	sb->s_writers.frozen = SB_FREEZE_WRITE;
>  	/* Release s_umount to preserve sb_start_write -> s_umount ordering */
>  	super_unlock_excl(sb);
> +	/* Let the grace periods of all levels run concurrently */
> +	sb_prepare_write(sb, SB_FREEZE_PAGEFAULT);
> +	sb_prepare_write(sb, SB_FREEZE_FS);
>  	sb_wait_write(sb, SB_FREEZE_WRITE);
>  	__super_lock_excl(sb);
>  
>  	/* Now we go and block page faults... */
>  	sb->s_writers.frozen = SB_FREEZE_PAGEFAULT;
>  	sb_wait_write(sb, SB_FREEZE_PAGEFAULT);
> +	sb_unprepare_write(sb, SB_FREEZE_PAGEFAULT);
>  
>  	/* All writers are done so after syncing there won't be dirty data */
>  	ret = sync_filesystem(sb);
>  	if (ret) {
> +		sb_unprepare_write(sb, SB_FREEZE_FS);
>  		sb->s_writers.frozen = SB_UNFROZEN;
>  		sb_freeze_unlock(sb, SB_FREEZE_PAGEFAULT);
>  		wake_up_var(&sb->s_writers.frozen);
> @@ -2258,6 +2274,7 @@ int freeze_super(struct super_block *sb, enum freeze_holder who, const void *fre
>  	/* Now wait for internal filesystem counter */
>  	sb->s_writers.frozen = SB_FREEZE_FS;
>  	sb_wait_write(sb, SB_FREEZE_FS);
> +	sb_unprepare_write(sb, SB_FREEZE_FS);
>  
>  	if (sb->s_op->freeze_fs) {
>  		ret = sb->s_op->freeze_fs(sb);
> 
> -- 
> 2.43.0
> 
> 

