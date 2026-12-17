Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511791;
	b=WJIMNUCUA61vNtkmYl8sM2qEn/D4yR7Jw8KAYlhJMR4L4GXmQGGmHHCchZLeWKqJT2z4
	 dFnQaauT/miJfOqc2mbzcENFkk4rYUNWnmO6x10qA0trS50X9DPp2Srf1EBXdq+newIY+
	 h3JDR8TsevebGAAZEwWuRB/RZd+FY2Gyv3TnQcGEVgI/96hFtkhM7DN11ynXfoiwwi1TK
	 WATAcTq2mA8XpcK26rc8dUy5q8f705+zpcQq5wHiz+4pDRf3dldj47tjHf2dqqm6KaVD3
	 Vd4MoHsx45ta0E1h7u9ecjwyopYSE+4opcyPraDD6hj4GB/mJzIr3XhyZwlVJhTyfgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511791;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YbcIA9M64L33eay6rO/6psvcxwvYjUxfBkTmnYPHkMs=;
	b=icHmGdSImwiR2d95KE/h2R8b5RauAAxOS/DHS3lXIP6WHtBRutBvnMW4qpYm39xqTJsS
	 TYdvaPMCpH9jRUMVb0wvar1kE/6D+OXrOKZDWpnF6GOFb64EUPVZ96vGsfJEGeV+npeKZ
	 0KiClCQ5DMA7sPZlcyLBYOlSWqgJWxOSbwd8pYh2h/eVPDAz0e8nxRif41B29c/uTie+x
	 W8vEG7LO0SCQjd5Qp8btIOYPK3Civi4k6YjxbaehTnVG6Rl0CO4ruiUxsMgtthPHykyWR
	 pvMx4M6HZLti1v3r+25/XPAuNvvI/6F00Gu3bCHUvY+IYtq5Iv3IuSwOqLlzfGm7tjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IQp1Ddsi;
	arc=none smtp.remote-ip=91.218.175.172
Received: from mta0.migadu.com (out-172.mta0.migadu.com [91.218.175.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38079606A323
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 12:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38079606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IQp1Ddsi
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=05sspAiKWAVbUBDVeTEcYhfFRKk9TTpGg5JPxheaBkA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797511787; v=1; x=1798116587;
 b=IQp1DdsilgpEoDeFBkBrlvNfWWA9KEQ8QROZtcqcIS7bqPEGN9fjnY4DdfirG61wqTxBV66c
 vEOCp/d5tRe2i2DaAGU+8X9fMK5ZWF1Vq8Jo+UIzLpDE6Nrdk3rx/pwhtMteW5AZI4UAL8PwVx+
 PUN3yYx+J4jIkF4ZpvrNtBVE=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id de2ebe9df229b485;
	Thu, 17 Dec 2026 12:49:47 +0000
X-Mizu-Trace-ID: de2ebe9df229b485
X-Migadu-Flow: FLOW_OUT
Message-ID: <eac9f1eb-421c-4aa8-99d7-51a065fd31b6@linux.dev>
Date: Thu, 17 Dec 2026 20:49:37 +0800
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
Subject: Re: [PATCH 07/13] cgroup: Rename the task walking seq_file handlers
 to cgroup_threads_*()
To: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 Zhan Xusheng <zhanxusheng1024@gmail.com>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-8-tj@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261215205342.1042564-8-tj@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/2026 4:53 AM, Tejun Heo wrote:
> cgroup.procs and cgroup.threads share the seq_file handlers which walk
> tasks, and they are named after cgroup.procs. Rename them to
> cgroup_threads_*() to prepare for cgroup.procs getting handlers of its own.
> No functional change.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
>   kernel/cgroup/cgroup.c | 28 +++++++++++++---------------
>   1 file changed, 13 insertions(+), 15 deletions(-)
> 
> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index d5618f6c5552..a6816c01550c 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -5635,7 +5635,7 @@ void css_task_iter_end(struct css_task_iter *it)
>   		put_task_struct(it->cur_task);
>   }
>   
> -static void cgroup_procs_release(struct kernfs_open_file *of)
> +static void cgroup_threads_release(struct kernfs_open_file *of)
>   {
>   	struct cgroup_file_ctx *ctx = of->priv;
>   
> @@ -5643,7 +5643,7 @@ static void cgroup_procs_release(struct kernfs_open_file *of)
>   		css_task_iter_end(&ctx->procs.iter);
>   }
>   
> -static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
> +static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
>   {
>   	struct kernfs_open_file *of = s->private;
>   	struct cgroup_file_ctx *ctx = of->priv;
> @@ -5654,8 +5654,7 @@ static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
>   	return css_task_iter_next(&ctx->procs.iter);
>   }
>   
> -static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
> -				  unsigned int iter_flags)
> +static void *__cgroup_threads_start(struct seq_file *s, loff_t *pos, unsigned int iter_flags)
>   {
>   	struct kernfs_open_file *of = s->private;
>   	struct cgroup *cgrp = seq_css(s)->cgroup;
> @@ -5677,7 +5676,7 @@ static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
>   	} else
>   		return it->cur_task;
>   
> -	return cgroup_procs_next(s, NULL, NULL);
> +	return cgroup_threads_next(s, NULL, NULL);
>   }
>   
>   static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
> @@ -5693,11 +5692,10 @@ static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
>   	if (cgroup_is_threaded(cgrp))
>   		return ERR_PTR(-EOPNOTSUPP);
>   
> -	return __cgroup_procs_start(s, pos, CSS_TASK_ITER_PROCS |
> -					    CSS_TASK_ITER_THREADED);
> +	return __cgroup_threads_start(s, pos, CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED);
>   }
>   
> -static int cgroup_procs_show(struct seq_file *s, void *v)
> +static int cgroup_threads_show(struct seq_file *s, void *v)
>   {
>   	seq_printf(s, "%d\n", task_pid_vnr(v));
>   	return 0;
> @@ -5824,7 +5822,7 @@ static ssize_t cgroup_procs_write(struct kernfs_open_file *of,
>   
>   static void *cgroup_threads_start(struct seq_file *s, loff_t *pos)
>   {
> -	return __cgroup_procs_start(s, pos, 0);
> +	return __cgroup_threads_start(s, pos, 0);
>   }
>   
>   static ssize_t cgroup_threads_write(struct kernfs_open_file *of,
> @@ -5845,19 +5843,19 @@ static struct cftype cgroup_base_files[] = {
>   		.name = "cgroup.procs",
>   		.flags = CFTYPE_NS_DELEGATABLE,
>   		.file_offset = offsetof(struct cgroup, procs_file),
> -		.release = cgroup_procs_release,
> +		.release = cgroup_threads_release,
>   		.seq_start = cgroup_procs_start,
> -		.seq_next = cgroup_procs_next,
> -		.seq_show = cgroup_procs_show,
> +		.seq_next = cgroup_threads_next,
> +		.seq_show = cgroup_threads_show,
>   		.write = cgroup_procs_write,
>   	},
>   	{
>   		.name = "cgroup.threads",
>   		.flags = CFTYPE_NS_DELEGATABLE,
> -		.release = cgroup_procs_release,
> +		.release = cgroup_threads_release,
>   		.seq_start = cgroup_threads_start,
> -		.seq_next = cgroup_procs_next,
> -		.seq_show = cgroup_procs_show,
> +		.seq_next = cgroup_threads_next,
> +		.seq_show = cgroup_threads_show,
>   		.write = cgroup_threads_write,
>   	},
>   	{

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong

