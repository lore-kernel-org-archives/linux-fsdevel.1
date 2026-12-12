Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091150;
	b=wjyFIZY60hC7aRnt5h1N90TV3OEUvuhvnVMdGK4lR/+LQTyEWyN6T+gMDYjGlDWOCPHJ
	 cvwMG3y3AC+Z8DKT7/XlccY3Ak519FxFTrjzDcEK+6zof7dmbfkqK7dqn1genySxvywuP
	 KJJYxZBA3/2pDagj4m5dNRCQ8sHRWDW1G57wc16lDBtvt4GSgYOiYwJV+BZ3TXn7j89J8
	 Jg8oPg6YB8cF6XlXOSLAfSjyQAUmLUDey0vzI6GQBWcVx9vzABITNlJlP94ik3AoPbdG0
	 0E17nAM1tXLqes2AEkz5HVU4mYZPYC6j+s2N3/bENlqYLx7EokKPX1QkNFR3+2HkuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091150;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=Az832DJds8O/V+m73vjpXHnHY7psk5iDMaUR7iGCAQ8=;
	b=OdvmOt6vmcsibI/F40m/KyqSH+Qv93otU+h60PmouqmejQNcNgPaxS+oxfIjQB6f1oYG
	 ETW/4N1qkepz8l+oemrScW6RRfSEbt3zxnXlUGHaa1sVSjmKvJszZfWV+ZSyxrN2Q7gnc
	 JqiCGFXBrQS/YAY3FCsKZUMeTuV37HzDcoeyldT4on/tcbU+wR9pd9C23J/g/YTTvj6MD
	 obL+toSNqYtZfdrDqsbkElOYgPJDerEez0xCT4sdJnV7z0jFyaqBbT92l/sE/v9CjSLsb
	 837IHQP++z15QyGrFj++2Hxc/qkF9KExfzTUWNlUGrC1WEtpLrOA0VrnUWEUBtuH6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FRyahM2s;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8019606A325
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 15:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8019606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FRyahM2s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797091148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Az832DJds8O/V+m73vjpXHnHY7psk5iDMaUR7iGCAQ8=;
	b=FRyahM2sxpzRZ6ne0vtm1eii4K/6faQlAGhOI5SoN3RdbbB/3K1vvWpuMKDbUCufAc2+jc
	U5Jz6+yFMzE5yCZa9wVeUY2UKIJ2mdi+jCRD49DM/wHgCW1qKDMEqDUZJAjL3VmJCf9Uf1
	v1/wmmYHBtIIRMzz25TxhnDMNy5S51c=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-59-WNq-Sw-lNQWtgaAeOQBFMw-1; Sat,
 12 Dec 2026 15:59:00 +0000
X-MC-Unique: WNq-Sw-lNQWtgaAeOQBFMw-1
X-Mimecast-MFC-AGG-ID: WNq-Sw-lNQWtgaAeOQBFMw_1797091139
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 80BD918003FD;
	Sat, 12 Dec 2026 15:58:59 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id C62CF1800351;
	Sat, 12 Dec 2026 15:58:57 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat, 12 Dec 2026 16:58:58 +0100 (CET)
Date: Sat, 12 Dec 2026 16:58:56 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pidfs: don't report ppid 0 for a task being reaped
Message-ID: <ax1vQOdPl869mgXc@redhat.com>
References: <20261211-b4-pidfs-ppid-v1-1-222cf81f958f@bacik.io>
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
In-Reply-To: <20261211-b4-pidfs-ppid-v1-1-222cf81f958f@bacik.io>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 12/11, Josef Bacik wrote:
>
> On arm64 PIDFD_GET_INFO can succeed with a ppid of 0 for a task that is
> being reaped.
>
> __change_pid() takes the task off the list of its pid and then clears
> ->thread_pid.  The ppid reads as 0 once that is NULL.  But nothing orders
> the two stores or the two loads, so pidfs_task_owns_pid() can still find
> the task on the list, and then we don't start over.

Confused... can't pidfs_task_owns_pid() simply check

	task_pid(task) == pid;

?

Oleg.

> Fix by starting over if ->thread_pid is NULL as well.  That doesn't need a
> barrier, the lookup of the ppid has loaded the same pointer before.
> 
> Fixes: 172658cf6009 ("pidfs: don't let PIDFD_GET_INFO miss a reaped task")
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
> I've seen this in arm64 guests with 6.18, which has that commit, and not
> any more with this patch.
> 
>  fs/pidfs.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/pidfs.c b/fs/pidfs.c
> index 8729452293a7c4..7b98739bdc8331 100644
> --- a/fs/pidfs.c
> +++ b/fs/pidfs.c
> @@ -497,8 +497,12 @@ static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
>  	 * while we were looking at it. Start over: there is exit information
>  	 * now, or a new task. Don't go by ->thread_pid, exchange_tids()
>  	 * updates it only after it has moved @pid.
> +	 *
> +	 * A NULL ->thread_pid is the exception: the task was reaped. It makes
> +	 * the ppid read as 0, and can be visible before the task has left @pid.
>  	 */
> -	if (!pidfs_task_owns_pid(task, pid) || kinfo.tgid == 0) {
> +	if (!pidfs_task_owns_pid(task, pid) || !pid_alive(task) ||
> +	    kinfo.tgid == 0) {
>  		put_task_struct(task);
>  		task = NULL;
>  		memset(&kinfo, 0, sizeof(kinfo));
> 
> base-commit: b3b75d4f18c4fe2f2be3cb718095483d46330808
> 

