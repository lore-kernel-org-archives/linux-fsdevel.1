Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797661793;
	b=qLuA11KFGJWt2dm+YSBT0Q+tcmiIIrjKX+kHoy5jq7b8Y+dVIB2opmksyhXj8LUjGhgh
	 HTSYXy0T69Mx2ni1Wxzt4nuHatY4OaPU1YD/MwQCnmSVosChCzLCH8MNEs5u1hPZRHz85
	 qGM/R5Bt4d5yxPeEROGCwCxrfk33g8QQBL7BavWA+Ndb6U5Z4zKI9OyqvN+rf4TiL8Ono
	 PzvBlvtAdyrtr3czRx+jhFl5/ZWhduTGaYw6LQpFxcqPYVfRKbWflQUij4or2ziU3sMoQ
	 13JfTNy5BZ0hLlcT4nQ0o0H/0g2j4MPR1S6w6Gtd0d+wbB7y0z51mV32OyyS58S3L9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
	b=M3nzzivlxO652ofJXOa2/WcQP8RMbkd1oQVs3zRQudxo8XKZJcb5xt61gKhTfKMRlg1g
	 ZxNs3NrfLnA7Kqez1VF36Rz0dPaR+IJZzPzSE6iYtIJqMLV9JSIXpmYlsHEkXGrnYtD3A
	 8R9h72ePZFICiUFlI1G0gnmSXwoUSojH0D+t8m/BXB7uIlPOksGNjkpP1HvPnpKyJWSGY
	 K2Q9LXTMQNs2WmtoN0mQ/gYaTo0OF9MxJXycQHpDhnuGuuwkv3l0QXAYgZ1/dMlrptgny
	 ZZE3L5ArWM5LOkOAUdpte+sbJoxBddHVxicDTzFlUTNkPJSny7DfJNv8iUwO3LZbOlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZNGgyfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0FE606A338
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 06:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0FE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZNGgyfE
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-680c678a6caso2270417d50.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 22:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797661792; cv=none;
        d=google.com; s=arc-20260327;
        b=QfGmPmBfPiRKAmz17s/rlfzoOJcdAcQnC3HvvISieWf3Bfb05y9QVUzkt/zUpaZaP8
         0CjRmRea+aScJjhzI3UxZrDOFAJ5obSabjnDecTZsTGojs4FKhorgl5PF//wCFZK+iPE
         nx8tV5StURkIYawP2BxIsvzNLHZq6W2FUY3g4IGmLLZUtyrUFuMQm7FL9EVCFWjGG7pO
         hDKbPplS1cHGdfvXlluT7QPZyia+lsrrJsAqj7CxXa/GPGx/WovOP6qGI+XfDjvCBS8c
         vLChVcCU89kJkI3nfNeiTCnOKIf7zNUTbqOOA0sCi9b6J5CQeKjWM67oXFfJAq0Tn66a
         OyXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        fh=eogh00Yxa5xcsT33RK3z2RoOORdQFVUIhvDY+Ca1KEM=;
        b=YPeVN7nDuB5sC1mWYLVgiR5vr8Pvq0KUEjxWP4UD1iCpCkw+Oko8X+96H+XOm8j0eB
         kxuSF/HVQbYKKp9GGDK4+GeoMm306qeJ/bEA3ajbsDzOrQDUcuhv3K1uOwULVZVXwCuR
         VnipUdGajR8Wln+fn/oYTTdFdXTN947QyVjxUx8+z1wV4IXhttRJlGfY6omcriCUAFoT
         jtOGglpLXBvqeNiX/7zvKC4kGeJYp+IvyBNlFvcjH2eO5zWU1l2Cvnl6lfNh3VBn62J/
         wQosg2amABLh73/cKPwJuDNrQPjrICMVKvFtL6vpqgG9p5+981M7dm4qBPeSaTRnOkZD
         5t5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661792; x=1798266592; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=BZNGgyfEjOwEEIuudbDPPOOyJECpe0cpSbEEZYE/t2d7Y369DeME1PUFHAbFIFVdzd
         usm/m4bffSBEa0qHivoGwVP4ZQKMHk9Ab4xIl6qpa4qyI0vhs7PJvpexYc9NlO6/3Dro
         EuO2uYRRVOzbCIO+AJtaGMBywXZ/ZiKlpSYOMzP4BoNwQcKuPFxc8l2U2ncHnrC/Uj75
         IYIgOFYUuRDmby9sr+D34LACxwFdTrSez6iE5mjDd6z7BDlghs5xD6cm01H/hhpK0KeX
         p67F+txYS1q4sTYOzpekhCse9CiY+GqqtH4rH48i2+1RjTHpPbE+5atWGHv3NhYASI04
         vyjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661792; x=1798266592;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=fWzDXsaljVI+Pi5yGgjHw3q0TQkULKCLKx5OmS1giBZcwjtVB2BeZowpOvdwCo5onE
         GuEpe0Zp/jUOJ1hfb7WKXvk2m5Ryt/2uMYe2SVSCTi55stX+NJb8aAGf6iJn71UFakBB
         8L9oOhuOAThkDQoH2Vujxuk5e549S6zoKY3ishEJGIRWspeT6bq7zQvbEFVBpDWQ5aIr
         xHUksGD3mFRIOGIdCPmKn9+rbY1QpopmaDyvNln86SBlPRDyDJ1byM9ZOSSRUPYrMTh9
         XMN0xmb9Stk6kuUv62Z4+wP+YDItDlSoC06vTCM3NmYskbjqp+zUss35EBmDABwxqk3i
         7Fgg==
X-Forwarded-Encrypted: i=1; AL+hErGDBkFDW/tuLIMG3EEB5najKjhBIC2uaxOs8d98oygHuRg+xWcuolM/AAHLyPofHhJNkgN7l93D30yEgX2Y@vger.kernel.org
X-Gm-Message-State: AB4q+uHVJbV3y7pNMbvEZRFROGGmJhVSGvuO9SVbCdzmb9xWRc7ufUOS
	uzydBlUFtCFFj3nT7TJe5ze0bpWO6PQ/kXL+wduhu3/jhVo56qeo1EHfZFM1DkmuR/8qaRVn87n
	SbHfYSjDj1WChXD9wUUR8O2x/lOs4gXI=
X-Gm-Gg: AZFdTZc1gnFwmeRhWeKVkNWG8qzKSyc8yhPbOHFbqw+/TLFWMwezlNJEVGGtvbMZ3Z/
	0TgKQQDxQS4j2fp+j37s4U+/NaJid56qB9Io1RD4NAOOCzrqeYY3eL90O/qyEkUrz8FF4AbpFCL
	y1/3uurM3iOKdVwHyVdYkGfDoPetkN+fk8MWt9yktnPSljfaxYtHGScw82HRhYmGKzvDdtQL9n8
	bw1jIix6YPQSBDbzFdG3Y4U4ZoD7AqtrSnEt9NMEaCQ9CWGQ7NfPcs2oO6/ZlXMRJhumCzcs43l
	kjgxQw1b6EaudgLI0ymKbNVWyxUk1qkb5Z/HqDuQ8XYuG5Oewo3ez9SjNotfAz0FEI9Y+QdhpXa
	+AWwFiKUHNLOETGTwc1mxQustK810DdsS0leqWQLL633fzBCvgnqAcwtf
X-Received: by 2002:a05:690e:13cd:b0:67d:d80e:bd7 with SMTP id
 956f58d0204a3-681d9f96e41mr203461d50.95.1797661791798; Fri, 18 Dec 2026
 22:29:51 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com>
In-Reply-To: <20261219023133.45-1-ndokutovich@gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 01:29:40 -0500
X-Gm-Features: Aa3M54rvEw5o0ujrnw5sbuxMguRBgsbGzFBAZkGuhATPBqNCRW5eB2WLCXrIRfg
Message-ID: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

Sorry, not a kernel dev here :)
Tried to run some repeat tests on my proxmox using the same
`7.4.0-rc5-cifslab` kernel, with and without your patch:

| Result | Unpatched | Patched |
| --- | --- | --- |
| Data written | 4.28 GiB | 4.30 GiB |
| `EFAULT` | Yes | **No** |
| Retry branch triggered | N/A | **36 times** |
| OOM killed | No | Yes |
| Full 10 GiB copy | Failed | Incomplete |

Will try to get more details, but Codex is refusing to do anything,
considers it cyberthreat

On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
>
> netfs_perform_write() faults in the source iov before grabbing the
> destination folio, then copies with copy_folio_from_iter_atomic().  The
> faulted-in pages are not pinned and can be reclaimed again between the
> fault-in and the atomic copy, for example while waiting for the folio or
> under memory pressure.  If that happens, the atomic copy can return zero
> and netfs_perform_write() returns -EFAULT when no bytes were written in
> the syscall, even though the source buffer is valid; retrying the write
> with the same buffer succeeds.
>
> This was reported for CIFS buffered writes under memory-cgroup pressure,
> where the write fails with -EFAULT after several GiB while the mapped
> source buffer remains readable afterwards.  The bug was introduced when
> netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> path since then, while CIFS only began routing buffered writes through it
> in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> the regression appeared.  On the unpatched kernel the same race can also
> end the syscall as a short write.  The failure is reproducible on 9p with
> concurrent reclaim of the source pages: write() returns -EFAULT and a
> retry of the same buffer succeeds, so the same mechanism can explain the
> reported CIFS regression.
>
> Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> drop the folio, reduce the chunk size if allowed, fault the source pages
> back in on the next iteration and retry the loop.  Only return -EFAULT
> if the source pages cannot be faulted in.
>
> At the minimum chunk size, retries continue until the source pages stay
> resident or the task is interrupted.  Each retry passes through
> balance_dirty_pages_ratelimited_flags(); when that does not return an
> error, cond_resched() allows the task to reschedule.  Signals are checked
> after acquiring the folio.  A genuinely unreadable source still returns
> -EFAULT at the loop-top prefault when no bytes were written, and partial
> progress is returned as a short write.  On the same base kernel with this
> patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> the invalid-buffer, resident-buffer, fsync and readback controls passing.
>
> Reported-by: Roman Rus <rus.roman@gmail.com>
> Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>
> Roman, could you please test this patch against your original CIFS
> reproducer? I reproduced the same failure mode on 9p, but have not yet
> confirmed the fix with your CIFS workload.
>
>  fs/netfs/buffered_write.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> index 42ca521fcad3..cab03444b9d5 100644
> --- a/fs/netfs/buffered_write.c
> +++ b/fs/netfs/buffered_write.c
> @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>                         break;
>
>                 cond_resched();
> +               continue;
> +
> +copy_failed:
> +               /*
> +                * The source pages can be reclaimed after the fault-in above,
> +                * e.g. under memory pressure, in which case the atomic copy
> +                * above can return zero.  Drop the folio, fault the source back
> +                * in on the next iteration and retry instead of returning
> +                * -EFAULT.
> +                */
> +               folio_unlock(folio);
> +               if (max_chunk > PAGE_SIZE)
> +                       max_chunk /= 2;
> +               goto retry;
>         } while (iov_iter_count(iter));
>
>  out:
> @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>         _leave(" = %zd [%zd]", written, ret);
>         return written ? written : ret;
>
> -copy_failed:
> -       ret = -EFAULT;
>  error_folio_unlock:
>         folio_unlock(folio);
>         folio_put(folio);
> --
> 2.43.0
>
