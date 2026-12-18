Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593240;
	b=0c4nk6NVf7mEuaDce67r70BfUWtHVXkZftvSou0tFDejCKQQeVrX1uEm6WfepjvcP8tg
	 RzzCwMUnuc1sv2WB/gOs79WtMzHQ0ezUJYr8s6JopCjR8K1wv48bxJ9jN+1vCIVt7A+bT
	 QUp+7FJb4OA7uS2KoPprK9uBkhbc6VHFOkESkW51t6I9vAGgA5s64YRPxlum2Aw5+poF5
	 3I+Wjv28PfZj+sb1gOGlPNqGUVgeW79TjsAWlDJi8tZ20h7xOuDMkCJWQJN43GLMJM4S9
	 B3zAQQhJJMg+Kme27zbGbXAA6oH/0GgZbFdgO7FQvMuDoE5ak34b1tReNH70yXEXM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=SQRiOIczJVbc5vEe/we6S/89U8WC0o/kE18B6deaVzc=;
	b=KB8wOaNv1gwRMVdaWdgc6acjUtLwSZlxCFYYaNtcB/YWaHbFXHvhztrsQ3m+Rom9U+vH
	 TGKf5GXy3e1dvUe4FWcMzMVFFaGpmrnoBQISBsIsuDfcyFbEq6lEvJ90TVNs35Y7+gUce
	 rCtzg9O6QKXqJYX5zPRp/dc/Lku3pjYeQ+clHAlRA3jCvYOmxOBZhMtwkQt2tEU44rwIH
	 cMe2w9tokScSNAzwpjRkaDj2Uwta7FE5iCWgSzBcX7ftisEQyNyzcO2JNgdlGOVi2LiLn
	 dLFg4tcyy3eOYWeuouGgX617ALydhkTWbZoah583HjKDeLdY2Fw9kBascwj4vbqhexA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EO0u6Fi4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1297606A6BC;
	Fri, 18 Dec 2026 11:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EO0u6Fi4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A7981F000E4;
	Fri, 18 Dec 2026 11:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593240;
	bh=SQRiOIczJVbc5vEe/we6S/89U8WC0o/kE18B6deaVzc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=EO0u6Fi4/hUzrz7ErgvviAEXIgHIxQQRfilsDzCghSMekvYW/1Kbbk2fVP3X9uhlO
	 cJvwpixNVSlmpBQhnldS/B1tzTG0EzhY9UW3BSIZ8H9kfK/9Dq4B0f1WPrSy/kFV7i
	 FJao5SCmqujp7vo1Fd8eXCHc4P/JhTaj1j9Z2ErawyGnMTTLxG9waEGt+d2D5pcI3L
	 nYIYCMLgZipngGAdj1nbzeQlfVzrRNU6Ub5oc3tyZoYJF4/aP1S8y1LMu4koBoUef3
	 dCZJXkdZ/rMKrqnCusiOXN9QREbBWUDqrG3B8uf1F+cQ4qTYwBJv1DcK+TUA4Uph1O
	 8i4KMpQOyHOzg==
From: Thomas Gleixner <tglx@kernel.org>
To: Jarkko Sakkinen <jarkko@kernel.org>, Andy Lutomirski <luto@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, Jarkko
 Sakkinen <jarkko@kernel.org>, Andrei Vagin <avagin@gmail.com>, Anna-Maria
 Behnsen <anna-maria@linutronix.de>, Dmitry Safonov <0x7f454c46@gmail.com>,
 Frederic Weisbecker <frederic@kernel.org>, Vincenzo Frascino
 <vincenzo.frascino@arm.com>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND] vdso/timens: Publish frozen offsets after vvar
 initialization
In-Reply-To: <20261209221145.1259129-1-jarkko@kernel.org>
References: <20261209221145.1259129-1-jarkko@kernel.org>
Date: Fri, 18 Dec 2026 12:27:17 +0100
Message-ID: <87a4m2esmi.ffs@fw13>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu, Dec 10 2026 at 00:11, Jarkko Sakkinen wrote:

> Concurrent time threads can see frozen_offsets before vvar_page is
> published. Synchronize the froze_offset update with smp_load_acquire()
> and smp_store_release().

timens_set_vvar_page() is only invoked by timens_commit().

timens_commit() is invoked from three places:

   1) clone() -> copy_namespaces() -> timens_on_fork()

      If and only if the new task is not sharing the VM of the process
      which creates it. The new task is not live yet.

   2) exec() -> exec_task_namespaces() -> timens_on_fork()

      If the exec()'ing task gets a new name space. That task is single
      threaded.

   3) sys_setns() -> commit_nsset()

      If and only if the validity check in sys_setns() succeeded.

         sys_setns() -> validate_ns() -> ns->install()

      timens_install()
         if (!current_is_single_threaded())
         	return -EUSERS;

So where exactly is the concurrency to protect against?

Thanks,

        tglx
