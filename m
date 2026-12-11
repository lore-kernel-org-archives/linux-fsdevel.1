Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983734;
	b=1VQx8Ae98KXrQOJOdZURpyLBEIhMN6sEYZLK8pPe3X2IyPz1XeIZbqkDrCBzUHOWs+U0
	 ThqNDw9MgJW6EG7uxcB5HK4c+MAFqpBmfqityTFZtSfm2e8cYyhfzYKikwcS9QWh5tTeJ
	 9PA8aVcqPyz5ALybYrtvkvHiv36ZxIo+Vwm7J3VbM7h48XKbScKNXIywUr3i+qwo79Y8n
	 wtzv9BWnhIaIl6wvnVOvWlcnuYyEnGqhxHyIYhGWcIISvAcbJ+JlFGhlPgE+F6mWmeOxW
	 QTn9ngaHQaCvSOVY8pfgj/IdANxqtt2eT4WlQ0inLCDS7PibtCfcmoqZlgixL4gwlUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983734;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Gcu0HysbPAtCfzw2lgO7Lh1xn5PuVQohBYVPCkdhi9c=;
	b=v+o5zdZWclgPFYAb7VeCupmMa5LwnTHCuLSMXaWIKwJDPx7KMW7NJHN6JOWYhjqB+Jq9
	 o9x1rpwrO6EuWnZ4qUp5ORrIJ4zcTkPoJtMClAzKxbpkwHM8hxMCQusW6zDNbi+7NdI0n
	 hcH8mjlhl1m2Vw2W6MRbXhbhY3A/UMGkMDReWmc0v3ZaKgPnsHnIQ9e/I9mZPEoNvxx8z
	 ijteLT9nndiHuphXfB6BluDc6wE79unDnpwf7ofMtrRXP4sjzx7690O0LQHbzgSlwj78I
	 YxpZZOs6EptVNjCLk25cgPa4yTq/Jdej6yrGq7X+6JFKc9MJN6s3BJ+i972c5fUbbUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XU4UiNL7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D2A606A325
	for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 10:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XU4UiNL7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD59F1F0093B;
	Fri, 11 Dec 2026 10:08:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796983734;
	bh=Gcu0HysbPAtCfzw2lgO7Lh1xn5PuVQohBYVPCkdhi9c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XU4UiNL7sXMoNRVIVTTZ0VNos+dgdw1evZtqJCKRo3I/xmekSpBy5XrcPJUSKePd/
	 ISm+vsf6W/2aVei+4aWmJRuMVOQusz2UWNdS28wHvYg9gLTTJuMX/27M71uQkEKIpK
	 bA6/7BcDEHfBVSBAMQ4bIbzsTPHiLNbF7d+vzdRw=
Date: Fri, 11 Dec 2026 11:08:50 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>, linux-fsdevel@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH] kernfs: fix a race on the count of mmapped files
Message-ID: <2026121137-clapped-settling-7e64@gregkh>
References: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>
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
In-Reply-To: <5b475a8cf2754be4ac84cff41030c097.1@linux-foundation.org>

On Thu, Dec 10, 2026 at 09:23:13PM -0800, Andrew Morton wrote:
> kernfs can leave a file mapped after the file has been removed.  A
> process which has mmapped a sysfs binary attribute keeps access to the
> memory behind it after the driver has removed the attribute, where it
> should get SIGBUS.  The same race can also fire the WARN_ON_ONCE() at
> the end of kernfs_drain_open_files().
> 
> It is unlikely to be hit: two processes have to mmap or close the same
> file at the same moment, and the window is a few instructions wide.  I
> know of no report from the field.  KCSAN reports the race.  With a delay
> added in the window, the mapping stayed readable after removal in 20
> attempts out of 20, and the other ordering fired the WARN_ON_ONCE().
> With this patch the same tests get SIGBUS and no warning.
> 
> The cause: kernfs_open_node->nr_mmapped counts the mmapped open files of
> a node, and kernfs_should_drain_open_files() uses it to decide whether a
> node which is being removed has anything to unmap.  kernfs_fop_mmap()
> increments it holding only that file's of->mutex, while close and drain
> decrement it under the hashed open file mutex.  These are plain
> increments and decrements under different locks, so an update can be
> lost.  A lost increment leaves the count at zero with a file still
> mapped, and removal skips the unmap.  A lost decrement leaves it above
> zero forever, and the drain finds nothing to do and warns.
> 
> Make the count atomic.  Taking the open file mutex in kernfs_fop_mmap()
> would also do, but that nests it inside of->mutex and mmap_lock, which
> nothing does today.
> 
> Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more aggressively")Cc: Christian Brauner <brauner@kernel.org>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Tejun Heo <tj@kernel.org>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> 
>  fs/kernfs/file.c |   13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
> 
> --- a/fs/kernfs/file.c~kernfs-fix-a-race-on-the-count-of-mmapped-files
> +++ a/fs/kernfs/file.c
> @@ -23,7 +23,8 @@ struct kernfs_open_node {
>  	atomic_t		event;
>  	wait_queue_head_t	poll;
>  	struct list_head	files; /* goes through kernfs_open_file.list */
> -	unsigned int		nr_mmapped;
> +	/* incremented by mmap, which does not hold the open file mutex */
> +	atomic_t		nr_mmapped;
>  	unsigned int		nr_to_release;
>  };

Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
