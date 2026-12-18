Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631212;
	b=yPSZWQzkVswmM/GjimGnDrWv1X6hw0n1n/cGbHCnYdHrDoptoTWtAmhG+pndRSsYTIJr
	 IMm1XBIZVbY6/RjxztBoY/OofKyRlCXVre0kU2uIznHZn4cXfi1+M2ieEPcN47lvnPz1F
	 J0YCRVlUu6Vni2/xSFMk5VWEHVMOEhe7GtmtZd2Vxu1DH6xLlNTbXPYvB1yfasBl2JRKi
	 1bRo6PvoAwIZEWOUq+Gpgy5Jj7vvQKuqt0tTj6wMafxHnsFPMZaI/9E1lQrGFK+0IVDQL
	 iOV775ZRKuUhPLFJuKq/hRNvDSIg3DCxwiNgmb3w8NsRX8OK+h86IFt8gHZrBt18FRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631212;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cqpk/mzLpDd6JPQ5+p+pq6oN87bBKKJkiORnxEh4lV0=;
	b=iq5l3hEoc98xaxTMpkbX2foYQbS8NeeBxb+UtO3B4kXh49jT0A53hqmb/aGJW13nWJ41
	 sYo6LOkvtt3l2xfyyY/13KsoI2UYTDmcyrgIabOgiYgWH7XLwOBMoCmy/m8FZ/SWsu9Mv
	 3LVrErW7jBZKYRemKUQQBSFBwTBJjOLVn3IPfVK9G3xIzLRmIESSgEzQwXxlKndFRGF6F
	 oDjkEi/29qrhcMuMDmOO2BSlbXlUUqjjA2eg9Ms5D1Qnd3bT4cW8iUr1PRsdAfjM8nw1F
	 GADv+7XeIgQ/X5MMZMjXEaiJn0/F4vk/bShqePWSudlMTJSEkjDgvedcD1XNmt5Pp/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Je9pFCQa;
	arc=none smtp.remote-ip=91.218.175.14
Received: from mta0.migadu.com (unknown [91.218.175.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E644B606A682
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E644B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Je9pFCQa
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3QgXrBfdm6mxhNB/YJFCxGhOw+uCEeibYJw1e5K1oek=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797631209; v=1; x=1798236009;
 b=Je9pFCQa/I5TGJVugJpL7LuX0GI8kIKPs4ZIeJqkzLXaMvIkQYZ955IrLLxez5WCIB+eiOPq
 LYt+YHP4vNlnHW9rZwDM/7Db9pqwTC0emU3jpfixBEI2gGgfiZM7iAegJJT4TaZAHt5G8vzFJP5
 6ylKkAAeR0VMYzNkJNamYVHU=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2c52fc4992cc7439;
	Fri, 18 Dec 2026 22:00:08 +0000
X-Mizu-Trace-ID: 2c52fc4992cc7439
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 14:00:01 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>
Subject: Re: [PATCH 01/13] sched/signal: Add helpers for using signal_struct
 to refer to a process
Message-ID: <ayWsz7ZLXFtQz3vN@linux.dev>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-2-tj@kernel.org>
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
In-Reply-To: <20261215205342.1042564-2-tj@kernel.org>

On Tue, Dec 15, 2026 at 10:53:30AM -1000, Tejun Heo wrote:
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
> v2: Use get_pid_task() in signal_get_leader() (Oleg).
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
