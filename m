Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226047;
	b=gerNxXL6oYqjavWStxkbZsz8Rf6S/e5JI7KufesFdGWwUJmrwN1vbYIpxe5ujVmVfLMj
	 5QEqXq8cB6I5djh60Oef8ap9aXgD+lSCiShEX/BDNAVL0bI8xmAp77KiJ1pS2Ogpxl8fY
	 OJnnBvcSGXOnL9jHdnQGpULAjYIVpUqJYnj9ssa1eJQpS8RpZu+oZ0oTZog2oQKCMccoy
	 qFM42K+o1T4uvvDaGLMjUzW0AjCkk0ye5cOmH0FVxOi7lvygzAyYief7LnDmBuHo2ezIF
	 lf/QbN53oyofr7uK7ipJ1L5oLTaRmCi+WRXUt+8B2HtWsL9FD1xDuJW8eBtaKXMK7YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226047;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=rBoVlKGOXNM48MCM03INf7VmfV9s81M/bOp2WX+HuWE=;
	b=ngnDjx1bWXdXCWB2RXPhMGcryF0DP/ejRfUMW9FmkYNVjPRWFkJCdOd3yoDYyxs3jYMd
	 zRygRDU4TDbNbk8A0uQZPBqvK22HMfWQZ1luz9dfdElrqN+T4JkhW/q7hfNjRDclWMbOC
	 Oy26YR1N9M0X1jEPfgKGf+ppIU+TLygZgqBTtc+r1Bolm/K8m5M9s3Onn6D6zL7KHCCAc
	 FP0PF/x4E+W4+EUCpEf2DArQILJfNJlELSJtbhHUUSe+zi3y1YcfJNMNIwOIuyp0k801O
	 KG+XAu5Z+rSe7gi3VdbhfBdIRPmgo08brgq96ElH1UyhX63tuPg1IkEUEutYEYUN6jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kezCpvGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617A1606A322;
	Wed,  2 Dec 2026 15:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kezCpvGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D2E1F00893;
	Wed,  2 Dec 2026 15:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226046;
	bh=rBoVlKGOXNM48MCM03INf7VmfV9s81M/bOp2WX+HuWE=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=kezCpvGsJCkurLGrZ71cSxok4AcURFLClV6xhm3BqFbuK4SCsAp261TlkbwMtWRqP
	 27A4l09naqkNlhKvzHb9AAjn+8vVHIpNYqnEILkXdq+rRsFuh1Ka+KEl8eG++SEFC5
	 6+5dPsbzjpxI4itL3rGX28DpRaBJfmRbHGhSN9WyYbkwwHKGpqKWgKJLKS00TcwHtr
	 wWN/rMxEoIV0wAlotHk/kP0Ljc77HV6kq/NcmTOQ6BRRNjimZkEF+Q3DnexW9lFxrb
	 XnpxzRQieGwV/6Hgb81gtylmcMrBNa86Eh5hT9y4KfSPhAhrj52VuD0qPLCrrzaODo
	 5ZV0hPmPMTzow==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org, 
 jack@suse.cz, david@kernel.org, axboe@kernel.dk, 
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, 
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com, 
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de, 
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, 
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, 
 joshua.hahnjy@gmail.com, matthew.brost@intel.com, 
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org, 
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, 
 shakeel.butt@linux.dev, kernel-team@meta.com, 
 Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
Subject: Re: (subset) [PATCH 0/4] mm: drop folios under writeback on
 POSIX_FADV_DONTNEED
Message-Id: <179622603887.8228.3064886940483835054.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:40:38 +0100
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0

On Wed, 02 Dec 2026 06:24:35 -0800, Usama Arif wrote:
> POSIX_FADV_DONTNEED starts writeback on the dirty folios in the range
> without waiting for it, then invalidates what it can and skips folios
> under writeback. With small folios most bios complete while DONTNEED is
> still invalidating. With large folios on XFS a single bio can carry
> hundreds of megabytes, none of which leaves writeback until all of it
> completes, so DONTNEED right after writing a new 256 MiB file leaves all
> of it cached.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: migrate-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/4] mm/migrate: preserve PG_dropbehind across folio migration
      https://git.kernel.org/mm/core/c/282fe7c7

-- 
Cheers,

David

