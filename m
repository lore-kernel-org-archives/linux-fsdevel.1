Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864158;
	b=LG7jm8NVc2I5FnAEpjlqrjYp5laO0O51zuqDjLIiGXAkVhaw7nwVDemCTXzMdu7nQxlU
	 43ZirUZnr00AcCQ2qPjkyEaAABs+famuu9KByMbFKBMoDRj2tD2/1lnYdxAIxS7xgLU4+
	 Cot4Ev05rSLtd77HAkDzoTundjlqN5mMITsY1JfC+A5tQxMonvWVKaPICoTrAnGf1G4qW
	 hR98VuThlPd4Nl+GjJuGPydSoSWcdNkuknHjVxtqsUiQHmqpf4e89UbyUFayNg3eXHSqJ
	 4updYPYa0fX2HqQgKXgaaW/tAPiR3lmtyTXg9JX5hFXaPtFGOFzyBVERwUB0bplyNOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864158;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=7bs8AhLtzNEzLd+WsnSeijDAZ7QsepPGA66oreV//Og=;
	b=NrWJ+/8l6yriwttgcWYUUgD5mq7K6jkom52Ik2oAoa9tdKXJZLEHek6C0FCyxlTPqg+z
	 NttZK5RstAmyr8ShVytbH8BjpdxsAEWkdSCHFdC+1j4jW344paAtftJyflY597jVwKNYA
	 TPkw7d0Sbk/zWRVYOEKSFCbgav6wLonq549tZAPMGOso7tjr3ujV2Yu9za4djMRGhloYq
	 v5l0FX7gzh9E2E283ZG/+0tlmg8z5r9gL3GNvaWD8Qr4LKwt1IBJfiYKycroXz4IE0zoE
	 l32Z1FKCa8VGYqBriELgc10Z4xROAWpHU9ulyeed/1tAkU5TabvT2F2MD6TtCEEIukw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Ri4nu+1o;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MbuXKazc;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Ri4nu+1o;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MbuXKazc;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4400606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4400606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Ri4nu+1o;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MbuXKazc;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Ri4nu+1o;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MbuXKazc
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 33EA921CA1;
	Mon, 21 Dec 2026 14:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797864155; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7bs8AhLtzNEzLd+WsnSeijDAZ7QsepPGA66oreV//Og=;
	b=Ri4nu+1oTDVgSDHT+WR08BsO59qXqzajscRHdujRZvOvBNbfzbveqgaWGPxvvmPB7WWSfz
	aKl+t08++UIMn5vIsn1GQGD/JyOoJswltEckELo9p8hGYYJRpcmdPfNHOQlm5PBlgKJh6k
	7xRFhxpgVZO2wxu8eUgdji8DnS1qhTg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797864155;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7bs8AhLtzNEzLd+WsnSeijDAZ7QsepPGA66oreV//Og=;
	b=MbuXKazcdeKP0kVkN7HAC/7DO7DD7LNe+ne80rSKICiBmq1/iD7YlOW/r2MP2z/i7cZyC/
	3a1X70dywBIH3sCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797864155; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7bs8AhLtzNEzLd+WsnSeijDAZ7QsepPGA66oreV//Og=;
	b=Ri4nu+1oTDVgSDHT+WR08BsO59qXqzajscRHdujRZvOvBNbfzbveqgaWGPxvvmPB7WWSfz
	aKl+t08++UIMn5vIsn1GQGD/JyOoJswltEckELo9p8hGYYJRpcmdPfNHOQlm5PBlgKJh6k
	7xRFhxpgVZO2wxu8eUgdji8DnS1qhTg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797864155;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=7bs8AhLtzNEzLd+WsnSeijDAZ7QsepPGA66oreV//Og=;
	b=MbuXKazcdeKP0kVkN7HAC/7DO7DD7LNe+ne80rSKICiBmq1/iD7YlOW/r2MP2z/i7cZyC/
	3a1X70dywBIH3sCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E2B0A1339F;
	Mon, 21 Dec 2026 14:42:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id qvrLNNo6KWtkIAAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 14:42:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7F3EB19262D; Mon, 21 Dec 2026 15:42:34 +0100 (CET)
Date: Mon, 21 Dec 2026 15:42:34 +0100
From: Jan Kara <jack@suse.cz>
To: Phineas Su <pohaotw@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] fs: queue delayed_fput_work on system_dfl_wq
Message-ID: <nk3xpntfxuiwihzpcegyc63bpbcsq4occzpbtwop2wa6dlevmw@lpbc4w7erpgr>
References: <20261219193754.16095-1-pohaotw@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219193754.16095-1-pohaotw@gmail.com>
X-Spam-Flag: NO
X-Spam-Score: -12.80
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Sun 20-12-26 03:37:54, Phineas Su wrote:
> __fput_deferred() queues delayed_fput_work with schedule_delayed_work(),
> i.e. on the per-CPU system_percpu_wq. delayed_fput() then runs __fput()
> for every file on the global delayed_fput_list in one go, which can take
> long enough for the workqueue CPU hog detection
> (CONFIG_WQ_CPU_INTENSIVE_REPORT=y) to complain repeatedly:
> 
>   workqueue: delayed_fput hogged CPU for >10000us 4 times, consider
>   switching to WQ_UNBOUND

Hum, I'm somewhat surprised. How did so many files accumulate in
delayed_fput_list? The list + work item is mostly a fallback for kthreads
so I'm surprised it gets used so heavily. Do you have any explanation?

								Honza

> 
> Per-CPU workqueues are concurrency managed: a work item that keeps the
> CPU busy delays the other work items of that CPU's pool until it is
> flagged as CPU intensive (after wq_cpu_intensive_thresh_us, 10ms by
> default). delayed_fput_list is a global llist and delayed_fput() has no
> need to run on a particular CPU, so queue the work on the unbound
> system_dfl_wq instead, as the warning suggests.
> 
> flush_delayed_fput() uses flush_delayed_work(), which does not depend on
> the workqueue the work was queued on.
> 
> This problem was found, and the change drafted, with the help of an AI
> coding assistant (Google Antigravity) while auditing the boot log of the
> affected machine.
> 
> Signed-off-by: Phineas Su <pohaotw@gmail.com>
> ---
> 
> Notes:
>     Testing: Built and boot-tested on MSI GE62 6QD (v7.4-rc5 d14d00a5fea1,
>     7.4.0-rc5-test-vfs+). Verified via the workqueue:workqueue_queue_work
>     tracepoint that delayed_fput switched from "workqueue=events"
>     (system_percpu_wq) to "workqueue=events_unbound req_cpu=8192 cpu=-1"
>     (system_dfl_wq), with zero "delayed_fput hogged CPU" warnings in dmesg.
> 
>  fs/file_table.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/fs/file_table.c b/fs/file_table.c
> index 666104f6e..1125a23b2 100644
> --- a/fs/file_table.c
> +++ b/fs/file_table.c
> @@ -581,7 +581,7 @@ static void __fput_deferred(struct file *file)
>  	}
>  
>  	if (llist_add(&file->f_llist, &delayed_fput_list))
> -		schedule_delayed_work(&delayed_fput_work, 1);
> +		queue_delayed_work(system_dfl_wq, &delayed_fput_work, 1);
>  }
>  
>  void fput(struct file *file)
> 
> base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
