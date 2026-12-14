Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253569;
	b=bFuYawTN5MVqRTY8eapYpvKS+9uhXLNf8T+WR5+vtpVRxjpKZBXSfWUbpn5y4eE7MgVk
	 Up7yrsYHCeeNqCANauobjqC5wvr5jXRNlpMMHNVVMHU2KOJZv2VBjm5NxYwb2TZo41doS
	 0zduE/jOOMdFrectFBiZ6N+LV0Zh/wVPAURDOeEa6+JO7ru/1QNqer9WDqxzvt26RgAI9
	 Rhktaz3StRQ2un8/g6cAjxwL9+lrzjXI7Ef31Kw4/iiEe5F4nqiTLhA+0cd4vtDWh7SFn
	 aZnUySao+n0/ja7yEbbhNeeUbP33IsJn4UFfTKmA/ih+YnEPQR/AKAdDVmCNsV0sGgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253569;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=+KhKsgKRLjvqHqsEEQ1att8fNLgdStabWZYUGuiiLLM=;
	b=IXZLQPDPfz4n5dxG4OJYpvOiw2DnXW07+dShLdyeDttY+b/0kAZCXty79iBFpYHsmskZ
	 JGJU7G7AK3tW3A3wKS7RVh1AnWMHqgscxeyiVd+SGFIu8kU7jSmrbtIFuHcXN+MmOrgLw
	 kI6xs2eQvGwZP80ZUjEFDrA7GeOZeUvxHv+guTu1HcJGVcdmORZy6RaqDPHsFcFiZZnX5
	 tygyaQhj5aWUlmKB/30JyPlDRylRyROCmZm2CX8NKx4AQPW5JB8KKSnsHF6ZPyn4ZK0D/
	 haVU6skc2xmCXWqK4zB2bxIeK5VNOHnGvDKNqFpMTKW0txNwIzKxi6lNWgoFdgxsmFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gcrmI0Rg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA2B606A329
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 13:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA2B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gcrmI0Rg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797253567;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+KhKsgKRLjvqHqsEEQ1att8fNLgdStabWZYUGuiiLLM=;
	b=gcrmI0RgF2g0g/ZL0BTBkb/eXTbSXBojbPZ8E/7XnyQ0AJYPupn2YRhlW35QWHHUNuXiO8
	jTM3HqGD3KgPg53SJdlxxmYKB7iww6/VI8BWaGF+g8Mr++BSy/CJeAUVU7wijXbH7GEkih
	kdpXr4Vca1RqeGE+mANFgrJPKsYChBc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-132-YDLs5WVRNaqxM1OCYRuMCg-1; Mon,
 14 Dec 2026 13:06:01 +0000
X-MC-Unique: YDLs5WVRNaqxM1OCYRuMCg-1
X-Mimecast-MFC-AGG-ID: YDLs5WVRNaqxM1OCYRuMCg_1797253560
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4D798195608F;
	Mon, 14 Dec 2026 13:05:59 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 479B830002D3;
	Mon, 14 Dec 2026 13:05:55 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Mon, 14 Dec 2026 14:05:58 +0100 (CET)
Date: Mon, 14 Dec 2026 14:05:54 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, bpf@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng@xiaomi.com>
Subject: Re: [PATCH 01/13] sched/signal: Add helpers for using signal_struct
 to refer to a process
Message-ID: <ax_psgvWUO5g8MqB@redhat.com>
References: <20261212013028.2105011-1-tj@kernel.org>
 <20261212013028.2105011-2-tj@kernel.org>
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
In-Reply-To: <20261212013028.2105011-2-tj@kernel.org>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/11, Tejun Heo wrote:
>
> signal_struct is shared by all threads of a process and lasts as long as the
> thread group does, but nothing uses it to refer to a process. Only the tasks
> of the thread group hold references on it, put_signal_struct() is static to
> fork.c, and there is no way to get from one to the leader.
>
> cgroup is going to track which cgroup a process is in through its
> signal_struct and walk the processes of a cgroup through them. Prepare for
> it by adding the helpers it needs.
>
> - get_signal_struct() and put_signal_struct(), now available outside fork.c,
>   to pin the signal_struct a walk is at.
>
> - signal_get_leader() for the leader with a reference, or NULL if it was
>   reaped.
>
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Cc: Oleg Nesterov <oleg@redhat.com>

Tejun, this is the only patch in this series I can understand ;)
And it looks obviously fine to me.

Acked-by: Oleg Nesterov <oleg@redhat.com>


> +static inline struct task_struct *signal_get_leader(struct signal_struct *sig)
> +{
> +	struct task_struct *leader;
> +
> +	guard(rcu)();
> +	leader = pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);
> +	if (leader)
> +		get_task_struct(leader);
> +	return leader;

Or simply

	return get_pid_task(sig->pids[PIDTYPE_TGID], PIDTYPE_TGID);

Oleg.

