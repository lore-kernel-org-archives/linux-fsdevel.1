Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864519;
	b=aGozV4h7crjFnQABzEdXK+99rU/S3HJNp+P+Lf3Wm3fRocU925MsGKuw0fTDYWp5zeZ6
	 dB58++RW6rV3HbQ1nLau1sA5Y+lLzMoVhzwulOBYI7D83SrPjUrBZgXJCd+tqT6i0Oxf6
	 kb+dpoY3EIjPv0eEPFVEmroATDdSUHuef/Gcp1R0P1R/11pfadiaKFGV6dHLMMrClKp5o
	 DXX2t21nA8ZJeUqDMYyyDC8hf4M4qPfHDMdPgLVJDfLYKvJJOquzqMP/wOUVJvv/Y62cY
	 7WMnENar5LkGyvLbb3X0SCIN9MG0NTIzHNbPrHavDXnaT46lb0NnWiVjmaj2L1upyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
	b=IstXzRWXy/Md00XOZXCW6Ap+EKiKfpileFBxUVTecDYn3j9+nFTgqlToBlFMRtbZ/Oho
	 cG02+Vs2FDRYSkrrWvsDGM4BsFfjIeBkMM/nsqnljiuulX7NSk8SBlLBIoQcp/p7cu4pH
	 83DGTqFHeLSdqA2qYWVCc17x7syMtUBjYVovlN++T4ZkbTKUZWDEHXzEteIHP6zPWAL4E
	 O1DaZeBY74jfd8kzD/didPLWoW88cOz/JBZZhOztTVO118tXo6Oy8yG/Hz1I0RfOtzlOj
	 P70NDE6cq2Y51MxzEsPCIqPAchuc/+sH72nSFsZDKm1yuEuSzOqlVYS6qTH2YWnyrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="MRK/1aSI";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D0C606A337
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D0C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MRK/1aSI
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so10447265e9.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 06:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864518; x=1798469318; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
        b=MRK/1aSIHAOLT+3hvFwIqdG1L0EHMNrhb8UpHg6R7qP0+utP3KBKlDkau58NfukvcF
         wYYtdigZxX04r418JCorkWe/ggzKucAMYT738H9J8kBEvIWcovEwsaLiAfzwisY6Jqt8
         z/2m/0psWm7p+LucLcvKByW5MGUP/FgbLomdU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864518; x=1798469318;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
        b=YhZXm0FSeKhyFCkPc1EM/5olttgGboZzElmuaw2xA+hyyjZ4gXIozyXTfLR82+5/DB
         xlhruLWLdBWrBCvi8k15ITiJyuYgxHm1yQ3iWP3MTSt/g0OJ8EpilL5Qvosk+aOjeiuz
         SfmPc3qdS84dll30pNbAw31fZ8gpW+Y+HWp4BshvWMt6mzEO3TYv1i3U70pJIwmaUtYO
         bewChZeEmq12uvfkUUAzeUyHXbbSwNHrg62Z2a8I4+BZUU4vT6KgazSp1D/4AM3yPsMQ
         rm3u1FSVHTpa7PxtJwVeZVgHp3/M0TR5DKxiN19JFFKmKBC0rna8aF8uCGdHxAT605R6
         lZ/A==
X-Forwarded-Encrypted: i=1; AL+hErGuWuZOb1w/XRiFMkbC41rcFYHZwyK0hOPp6ZBwOtQWvJdx9D4GGymyWHnYHh3ip22yQ1AskUA/oydG3E0i@vger.kernel.org
X-Gm-Message-State: AB4q+uFss1t12GDK9cEaFIYlXO8blM+kd+qR4sFOEPb1vlQqKX0qbBJe
	pOqgE/FHQXB+uKHNhlO/TumS8wmEtPQLcVOA3E9/1GfgaB2ax+EwpoB59i9/ir2k2k4=
X-Gm-Gg: AZFdTZcPcB41wi0rTyhw2yMgislABl7nHrJY/+Sf5cXtafMjBMDMI2SbKEX56tZ3RbT
	bIaN3vhh7tbLdmfZ+YvShZ6FzHgpF2AiyzPuAdUnjpr/C8kzhnPP5fs4EBhM21JjWJm9c02zgJC
	OWti0Lm2MC7uery+M6l4JlqVy+qHZyHHAGbEdl/aunfeiqbjcWqClZkbjVjQN5VHr8kjpzkykhJ
	qoKOVGEHJ9ThNq0hrCz8NQGswsZFC7VXhz9dXEc4+t3vI/gvxhCaGQArBuFuLU5J8O0JvMZP3t9
	9q499/QwHhBvf2dh/NLGal7taP1StpjwxMYfRpLUCitfT6Eis0CVog1QJpfp+UtEi154aUO+wnn
	ML3IcPuzqewnCV3Pw+1RjrZHqfPUyAl8XVLIDkxI8fNv7pqN/hLts3CebDXjdkzWUsloyokLm+8
	5+6Ta8NwLvXAk4xB16taU6Rz7jGQr374zZADkHcpnL9J+oiWb8eguQO/KqwJzONvKx2sCp/QmEe
	WN3CMaFqDC0phH4wTkZ5wwYK47Ca1GDnnD5FXZssdNXfScs69okCBLVWgYxqGfnMNGQHXfFyr8a
	Irh626zjCLR6qQb/yPTmlZ4qI/mjEUhEdjEkQQi75MeeIlDiv3LJMhYzEJNJnissNo3SWqroO7p
	IoXYhDwgx4JTMWrsPsRyzV1C36tPvVKkOZNerWc3PZinrDJVxhjL4dP6Jrjv3KzujGaL8LbOjLu
	UCI5vuWV0p17kvX7UNQoZyObtQDVAtpdDiEvfCTeH/pMCMQL/8lKaiExwYybtoqC+VGTPWA3s4Z
	g73CcptMOqYwJhv9IlFjCmq92zoj74=
X-Received: by 2002:a05:600c:8716:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdb256b3b7mr115031125e9.28.1797864517875;
        Mon, 21 Dec 2026 06:48:37 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm173220215e9.0.2026.12.21.06.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:35 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:32 +0000
From: Chris Down <chris@chrisdown.name>
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8QPrCeYOV1PZn@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <cb126765-2281-4cbe-ae21-9724f9f546d2@kylinos.cn>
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
In-Reply-To: <cb126765-2281-4cbe-ae21-9724f9f546d2@kylinos.cn>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Li,

Thanks for the review!

Li Wang writes:
>The worker allocates all virtio_fs_forget structures from deferred_forgets
>up front before sending them. For the test case mentioned in the patch, that
>could mean allocating up to 200,000 virtio_fs_forget entries at once.
>Under memory pressure, the worker could end up waiting for a long time.
>Instead, we could allocate and submit one at a time, since the existing
>logic already handles retrying when the vring is full via the completion
>callback.

Agreed, that's better. I'll do that in v2.

>During unmount, virtio_fs_conn_destroy() sets connected to false on the
>hiprio queue before calling virtio_fs_drain_all_queues(). The drain waits
>on in_flight requests, while the worker would still try to allocate all
>those FORGETs that are going to be dropped anyway. Under low memory,
>unmount could end up stalling unnecessarily while waiting for allocations.

Yep, good point. I'll make the worker free the links without allocating
anything once the queue is disconnected.

>Inserting new forgets at the head of the list reverses the order
>compared to eviction; preserving the eviction order might be better.

Will do :-)

Thanks!

Chris
