Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260502;
	b=crH8/xm2gaENAaXQfVhmfVPQ2R++l/Q6MkZZxuIjusHpzc+VBasRoGLkUjjMysPAXqAs
	 juKaoKpMk9gXKTO2tKnvmypH7gtL1KFZ2tR2p2Lzl5/VNCPzjeJlNpdAsMfdK91IgNyH2
	 udrvWptPGpvd0VSVLsPYBxEv1TUGPH6uZiIO50thZRO2h2b5DEA/5HwhwAl6itBJTm3I/
	 LjyCFZgThGhoKfGuakNPPN7dkvF+0RBC55h9HI/VqLpOcvemT9+x5RSIBnwUYv60SxpRi
	 Mkv/0ANRFBXoGkZBqMc7O+j8Wqvgma8foY3QIxk2VIYEf8xv5CS3nI5V8mNJMzuX0qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260502;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=n78EUyCTTWeR4zFRZaJPpbkwX+f2d6HL5gQPEiDvCMA=;
	b=38IaGN244GSg4y1115Hqa6lLAsi1PkIkAYJ+vD5P4LBbBX7SmEXN5lL0qj3mjvMPdrSm
	 NcTJS/SJf2o0ayxgOh9Xmujt+hjLh3sCO0dVdOcufGpYiC+3jhhDjScPU/QUrCK3GJGx+
	 RXffeEjpuOCrPj7VpkOiOfoGY+MN/A4Yg+CAXOO3/nf4J1KzsodErtas9G5doJo1Zh+ix
	 Dux7YWoh68JxGvBOLQAbQ/1gyREimk4F/6QREFL8gtn6rH5aaRIZNWy7swnsQ7BHwXOcZ
	 /L1+RIB/SbOc5z7V5mcRVcliYrXzFAQKWG6EECwCLj4quIYN1p3OQAiYnMxOMIAdvbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NEpsXjEo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X3N89QRe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B257606A31D
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 15:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B257606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NEpsXjEo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X3N89QRe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797260501;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n78EUyCTTWeR4zFRZaJPpbkwX+f2d6HL5gQPEiDvCMA=;
	b=NEpsXjEooKR6hGWHNMlebnJN2CK7JdbHKoJoo1fv6483vecfAXDa5b9fT0sZw5AjPYNelt
	fpd/eGK2PUl2MYOl0quhRl3+qI1YPpHWssNnM/d+WqkMvlex2nKhfACDM4WIPRQ3hOJE+n
	3yiVMx1txL8+noeY0+Lruy3Ta5b+N10=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-570-8EQAOd-TM8WZM6zuTmRP2A-1; Mon, 14 Dec 2026 15:01:39 +0000
X-MC-Unique: 8EQAOd-TM8WZM6zuTmRP2A-1
X-Mimecast-MFC-AGG-ID: 8EQAOd-TM8WZM6zuTmRP2A_1797260498
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5705787eec.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797260498; cv=none;
        d=google.com; s=arc-20260327;
        b=clZL1ZJjKkiALDgRvqq7y/sZPEsXDzOB14y21Y+j5YqS1/QqI/J5FLpa7ipkTO0mtN
         PiB1GgCEt4ngnvuOQafbUNOEXXKVWTqjRDYi8ZeHxL2M5/PkCPvwhRTBk2H125rq7zCS
         Gl//XodUPhUHDY2GtjTd4w+xv9wHa+nZN5OsUwtLbLoLJnd9GwTjYxCcR9bHGdNagDqa
         aDHzeO92Z7jv9Pesv0IkKNk4RBeKl3B9kJLUZ5pbwBQA3KjMGUdj5MSJR/3ylbL6kNsq
         JEQESv2jYoeJoZCH/F44sFmaxrvEJgYtczRxxVGSbunbYGyKNVuwQVfuL/uBRWURo0pc
         103w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=n78EUyCTTWeR4zFRZaJPpbkwX+f2d6HL5gQPEiDvCMA=;
        fh=H3E4XcbLOZLZuRvaPlwcEgSkUoYcXB4wIwi9i325Z94=;
        b=idWQgRTbi2d1yzdx/FWUjb++SHVudsF9Y5JSb3hkWVuBen5kb5iBxjoPY74vnSWdlT
         UwOL76+89kjsrIgpiYUdYu2Q4NN6JepKethC4qr/9QjIdlpr59OpmvFbZVeKmKPZsaPt
         P1tH3F9JsXM9Kml54LFfMrP/h9VDwIMOuOe0KhMNyI9zl1SK+KZ1CX9Tp1W/sp01Ly1A
         Wh7M6/AtRkU2k8AsD0iYlfr+sl17PpSw6L8qqK0F6sXdpOty9bJdHk6aKD116ln8qgyq
         uYv00W1739XZRVN135U2raxzYG3ja9PZ/fjC3vu6pSUDCVwhqKr+w0FOO0BDe8GDc27Z
         b9Nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797260498; x=1797865298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n78EUyCTTWeR4zFRZaJPpbkwX+f2d6HL5gQPEiDvCMA=;
        b=X3N89QReaEj9SAXraBjurRoMQxgfiOtkrF3pSmDYcMcYgssdYGri8JLH5XRxWwpice
         578LjntBEeF2AOUyYIlYxZwro4q2WLPFQEiVVlOn+xQMyt+KzMMRTjupjCqaoUbNYmN6
         kUtnv3aUkde/JHI0ewGdbr3vMdZ6IaBygsea9w9lC1iJl4iU8kO2Kv80FP4M7bwP+ENy
         rqJnG5h63hWtPN7QUIyXxPtcAUIVVKCHbYpWRGO0afBcIe+LHdf3WDt1agMJhmBGwBeV
         eZuNc97EUO+5UlmzD2JWtt6iTd56/vqc4HKsn33OlDmgxIl8Hl6t9OLoGossbeQFie5O
         EUsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260498; x=1797865298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n78EUyCTTWeR4zFRZaJPpbkwX+f2d6HL5gQPEiDvCMA=;
        b=t0EAuMkEWJk481YvmRc7B9FZhfpRA16+NHhEvkEBCXYYXRYE4vzRkLo/hZtEwlMoyt
         I+jLWNyalXAE3fn5A/cSUjLxzObaRXpkRB2vUy3pgbbgsa5yqSN3L9ElTwSOCo+NLYEs
         SuGU4ds7ika+b1eenxBZQqhjWS1NQPSiiiFoj/7b7cZXIpH1udHUXMx+l/7yoRBcW4cJ
         fK/9oC2rTHuLQDhHiaHr8hZ1bFnHYEFy06TS5yLN0rPkN6EKA9kEs+b8NjGnhS8zQiXu
         3IyC01ovjFvZiZQ3m8SHZ2AdbCu0B9vyK4jynOTlWV+hXdqfZxjoQ/Ylb01ibKm1Ts6t
         PjBA==
X-Forwarded-Encrypted: i=1; AL+hErFjDTHLwjS7F8Rm9QxviEWYDXpnQd+Ycou7FyOhO2icRd2HAJS3i7HWHPWNzusg6qr83JdrnerE/DNLuai7@vger.kernel.org
X-Gm-Message-State: AB4q+uHTPfXz56Iez8WcxAbdjEBgBeRaUorPaF+AugcILPx+W4opQxhp
	Gz4EfHol506I+MuHRGQeN9Mm8IhbNkz2+zW3KFPzsxpQb3xsfD4FKgD+xY9IxXLK8M2l04GaXUF
	6kmHgIRrwlvNGbuQI8oteE+NaH1Q8MFrzIuQRLV+00bMJ1Yb6lsmejVCePY8y7dL5LxVf1TQjdB
	nzHoEd/DRVqvkTFj+IRSWdJZqSYSBctcjDEy+Xm/R7Fw==
X-Gm-Gg: AZFdTZdCZK3BJeTiHJEYj1ScQEvOf0Xn0p3inIokGk2X5N/cnvfW784SHibKujT11hF
	hdv5ad5zYirrGKLH7PzAA/CFR4Eqjx5fJoNloI6dcoGW2W76NnXZ7dvXCALXQ5UxspuOou7DgIV
	KsV4hL+dYXD3zHjseW1iEy+AjqPrn8eGsklqAowJePCl7S6Hwxf4fm8ef0SwlvFN3XJ4EV8YyQS
	Eo5vNe4UeXNyFAYHsrTVOiSPDlvphhkNK+rNpGnUwGh9YC08JHdi/5dZEKAboCIiouIekKYJXFs
	T3PN1Q==
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id 5a478bee46e88-389f6479526mr9668429eec.38.1797260497781;
        Mon, 14 Dec 2026 07:01:37 -0800 (PST)
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id
 5a478bee46e88-389f6479526mr9668400eec.38.1797260497128; Mon, 14 Dec 2026
 07:01:37 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-feat-aio-kill-reqs-early-v1-1-927b7ae7d7d5@linux.dev>
In-Reply-To: <20261214-feat-aio-kill-reqs-early-v1-1-927b7ae7d7d5@linux.dev>
From: Jeff Moyer <jmoyer@redhat.com>
Date: Mon, 14 Dec 2026 10:01:24 -0500
X-Gm-Features: Aa3M54oF3vdBcr3upk92ifM6-vJdwy6GTGGFpjPAxJkmo9rv-5-SxSHAhkFyIX4
Message-ID: <CAJruOm_WbGhF1vM+T1NCQgPR10YOmohui1rObaDHxKs8sVexvw@mail.gmail.com>
Subject: Re: [PATCH] aio: overlap the grace periods of the kioctx refcounts
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Benjamin LaHaise <bcrl@kvack.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, linux-aio@kvack.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:55=E2=80=AFAM Qiliang Yuan <qiliang.yuan@linux.de=
v> wrote:
>
> io_destroy() and exit_aio() tear a kioctx down through two percpu
> refcounts. kill_ioctx() kills ctx->users; once that drops to zero,
> free_ioctx_users() cancels the remaining requests and kills ctx->reqs,
> whose release wakes the waiter. LVM tools set up and destroy a libaio
> context in every command.

Why do the LVM tools do this?  This is about the worst possible way you
could use aio if your goal is any kind of performance.

-Jeff

>
> Killing a percpu_ref waits for an RCU grace period before the release
> callback can run, and ctx->reqs is only killed from the release of
> ctx->users. io_destroy() and the exit of a process with a live context
> thus wait for two grace periods back to back.
>
> Kill ctx->reqs in kill_ioctx() right before ctx->users so that both
> switches to atomic mode share one grace period. ctx->reqs is only
> taken with percpu_ref_get(), which works on a killed ref, and
> free_ioctx_users() still drops its initial reference, so ctx->reqs
> cannot be released before ctx->users drops to zero and the remaining
> requests are cancelled.
>
> On a 32-vCPU VM, booting each kernel three times alternately, median
> of the per-boot medians (30 calls per boot, 21 for the LVM commands),
> range of the per-boot medians in parentheses:
>
>   operation             before (ms)          after (ms)           change
>   io_destroy()          11.58 (11.43-11.67)  5.78 (5.77-5.82)     -50%
>   fork() + exit_aio()   12.60 (12.38-12.79)  6.90 (6.82-9.78)     -45%
>   lvcreate              77.95 (74.58-78.23)  65.98 (63.83-68.85)  -15%
>   lvremove              55.59 (55.56-57.18)  47.42 (44.34-48.62)  -15%
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  fs/aio.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/fs/aio.c b/fs/aio.c
> index 8cf02878a3cce..90de03393c0d9 100644
> --- a/fs/aio.c
> +++ b/fs/aio.c
> @@ -724,7 +724,6 @@ static void free_ioctx_users(struct percpu_ref *ref)
>
>         spin_unlock_irq(&ctx->ctx_lock);
>
> -       percpu_ref_kill(&ctx->reqs);
>         percpu_ref_put(&ctx->reqs);
>  }
>
> @@ -940,6 +939,12 @@ static int kill_ioctx(struct mm_struct *mm, struct k=
ioctx *ctx,
>                 vm_munmap(ctx->mmap_base, ctx->mmap_size);
>
>         ctx->rq_wait =3D wait;
> +       /*
> +        * Kill both refs now so that their grace periods overlap.
> +        * free_ioctx_users() drops the initial ctx->reqs reference, so
> +        * ctx->reqs cannot be released before ctx->users.
> +        */
> +       percpu_ref_kill(&ctx->reqs);
>         percpu_ref_kill(&ctx->users);
>         return 0;
>  }
>
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261214-feat-aio-kill-reqs-early-eb8b275acb5f
>
> Best regards,
> --
> Qiliang Yuan <qiliang.yuan@linux.dev>
>
>
> --
> To unsubscribe, send a message with 'unsubscribe linux-aio' in
> the body to majordomo@kvack.org.  For more info on Linux AIO,
> see: http://www.kvack.org/aio/
> Don't email: <a href=3Dmailto:"aart@kvack.org">aart@kvack.org</a>
>
