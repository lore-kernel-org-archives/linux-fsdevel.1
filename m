Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898622;
	b=c/s+HARJqgEwbyPF/WYsQuX3bpZw/3Gxw3V5u1ZrHMGjLsbs9whkZghO2AvwG2Osq2iu
	 yqSAEnhEfCOx87VcYtR0Vpjo6wPpAS9C9Gnd5hipk2YnqoWDbrberC5M7Rt1nK4XS3AaG
	 tPiQm929GFOb4PKVfpyhxMT8yLHsPxFsIiAkiUNwOkydcl63rEACoQ18dlh7dbfu0nANj
	 lnmTYv/rlFRbU9ne8/6LU5JrrP2ZX6PuAvzNShLshz5Uc4O/DWWLrwFHkfET1PAliR7xs
	 2cPkYohHGZcvKdRBTYx0E5V/EHlM0KHspDQ9seAEiKs3sK8rHiyvGlIiuhZgu7tr/sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mz3Pdr1GEFFDc5qlO7h7RSuYA9+5n3I+8Wp2pmAmcyE=;
	b=gZj6W1Q5+s6kSv67nQ+QekjCYWQVmVzQ5XHEdJghjzdbwivEfYAPNlUFvM3wokSp5wfa
	 LVpvlmLOINpadujg/fCrj/Sldv9A7NGRJ7Ietu8GutcMe6yG7fPaZ+33cVdyrrGjn6k8n
	 QFHLXMhqzHWVUyPM9NCw/1wblGFa+zLABJnqpJm6PgqW8m/OCrYmxTstk4/L0xn+J1pQB
	 vnE8skPaZUcR6zScN5hN1BJtO0fzlEzcPfhao5WtXdi2NktBGt4hExz9jq4eFjpX+lMnS
	 37wDWax8LDGIcTwDvuSkz3p9T6fH7SMip572B3Tg8Jd0JWQegJdoDiaRj5fQ4Kpv9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOXWxM57;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B8F9606A327
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 10:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B8F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOXWxM57
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so16771105e9.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 02:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898621; x=1797503421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mz3Pdr1GEFFDc5qlO7h7RSuYA9+5n3I+8Wp2pmAmcyE=;
        b=MOXWxM57YoK1ZdAyhbBTfqwVcrAJa/ZnnMDj/i7VX0NbbnwI5WmefSquprYg21S1Q4
         A655VU36gaY8zVaZPwdM5tw9lxwMgXm6V8qs8tTnlk4iVJCu9qJZ+JpA1u+hzTZmRXJ3
         I6pIvoKJijLU96RIfHP/kDKqJBUyP9oiGvUWP8KQBwt+lBpdc3p3LE04ZyA3PtoSaLRP
         2har5Hv/WMYqwNYLLrA14wVkkjKlQOIkS6RDrei2n5BiM3IEnNm5QsJSdSLWILZJQaQU
         hAtXngAo+uyPq8CRyA7vwXSuuPUvOgLQ5BelIuccYUUi3mxmVSSZcIruISkkzStElm2j
         YB7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898621; x=1797503421;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mz3Pdr1GEFFDc5qlO7h7RSuYA9+5n3I+8Wp2pmAmcyE=;
        b=RClAnKInZ6zrDQvBcbPqqUtvPLcmrkFA5vobdoTGJAsXe1dwBrTlnG7kFdN0wFSZsF
         3HsD24QMgiJnC9TFGrWDkcZdhWeQ3n5x7HJki3MMerXRrKRqh5Jyh8YSu42tPBfnqaDZ
         NFvsiDEF0Kb91fH3UvNDWJMbpCDvh1PUnR+XuPvpIapPXuCxzWvueAzjge/fcnyV+Xiu
         HmPHM3vAHNcdi9GojyDC1bo7VDTORBRXAuSorK8Imodq1DEhTc4PKmzAR4xw65B1fI4J
         Puw8xUenuuIR43q/3JrQKUCoIrAa8dnc2phyK/ww8TGK4dYfJ8rM9X086e62V469PVvF
         H3+w==
X-Forwarded-Encrypted: i=1; AL+hErGqwNSVW40YsA2LcmzhXaYezZLkOKKDbIkBVxo+KP1Sj9hrmMswojzsuWq5XZMNJe3Y83S4j4mYMvmUsk4Q@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ibvn7h35UubUCDgzAQ9I4srQP91+tIK1RvQfFi5SrabQQjw1M
	i+IcU1i5thzVJ45FF93+0VpyLcyPPGLSlx9UK7vCMWEl2E2UiiRnRfTf
X-Gm-Gg: AZFdTZfiHQqMmBRDvD6pHhKIVVVcHaOMH3LjGt4Df+YMj5tS4gDEYrfYxZfJcviL/dX
	cSZBb7ZqzGUgqjIf4eOZiXiZ+2018TmPOpE3o6h4ZZk3ruGegt0XE2u2ehUg91iki3UWmujCmfO
	MTG6NvONkCSCaGqyz8WDU++sKp4ocQs5mGfxeUL9JB/JGeQFST6Bulx6pN5rQOS63oMbne9hXSu
	jhonKtCcPnra7ByWKayjsWV5qgcdBfmG+jgk1fbxKcCfi1Lmcz3EBudWmOtiygOJ4VPGOfv2uyv
	GNhFKcbuEFQx9g9w22sCIqZbbdj8IayAF07Ry3VNBvv3E9P8fQliX0yGD5jp5OQ532eC0USM9ZR
	5pl/Rrt2lgqOoXaRiKrOhjbVr6g+q0HQjj1B+Cb1fGARlefu7UX6+2H35yzLSwXsjh3ucLqSNuV
	K/EbgDtNTQMBLXmx+VEbILECJDjgh3dmF6LMiS6K/dthz+gJ0gjaXnbUYeWePc19xCom3CrmUgn
	+TGgRAVIrS3KlfREOTOyMSUhoK+XfF4rXid412xUsXnBhZkjPqhSRWnT55/mFwfrxqf75FaGVRo
	6uDMY8ZzzL/IRzTRD0KaGhnsrnrDj7Q7avb0rpgmEH+/pxARFhssJ4jNxOIjN4TK9CyyZmNpmj6
	9Q3F73FI+ZNQ=
X-Received: by 2002:a05:600c:1da9:b0:4bb:e561:dda2 with SMTP id 5b1f17b1804b1-4bc0ed27661mr105503585e9.23.1796898620850;
        Thu, 10 Dec 2026 02:30:20 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a9041eesm36230825e9.0.2026.12.10.02.30.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:30:20 -0800 (PST)
Date: Thu, 10 Dec 2026 10:30:19 +0000
From: David Laight <david.laight.linux@gmail.com>
To: wen.yang@linux.dev
Cc: Joel Granados <joel.granados@kernel.org>, Kees Cook <kees@kernel.org>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/6] scripts/coccinelle: add check for ctl_table context
 in extra1/extra2
Message-ID: <20261210103019.402fd306@pumpkin>
In-Reply-To: <ec70e8d14112e603d61928db2b0c7a8c65290f72.1796838508.git.wen.yang@linux.dev>
References: <cover.1796838508.git.wen.yang@linux.dev>
	<ec70e8d14112e603d61928db2b0c7a8c65290f72.1796838508.git.wen.yang@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 10 Dec 2026 02:10:49 +0800
wen.yang@linux.dev wrote:

> From: Wen Yang <wen.yang@linux.dev>
> 
> Add a context mode script that reports struct ctl_table users keeping
> handler context in extra1 or extra2. It reports only forms that cannot
> be a range limit:

Is there any need to commit this?
Once your conversions are complete it won't be needed again.

David

> 
>  - reads that yield a struct pointer or an index
>  - writes of an identifier or of a call result
>  - initializers of the form &array[i], in files that already read
>    context, as an address in an initializer can also be a range limit
> 
> Reads that are passed on or stored in a void pointer, and writes of an
> address, are not reported for the same reason.
> 
> Suggested-by: Joel Granados <joel.granados@kernel.org>
> Signed-off-by: Wen Yang <wen.yang@linux.dev>
> ---
>  .../api/sysctl/sysctl_priv_context.cocci      | 117 ++++++++++++++++++
>  1 file changed, 117 insertions(+)
>  create mode 100644 scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci
> 
> diff --git a/scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci b/scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci
> new file mode 100644
> index 000000000000..6e3bd4dbcdde
> --- /dev/null
> +++ b/scripts/coccinelle/api/sysctl/sysctl_priv_context.cocci
> @@ -0,0 +1,117 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/// Find struct ctl_table users that keep handler context in extra1/extra2
> +/// instead of priv.  Context and range limits share these fields, so the
> +/// reads and writes of one table must be converted together.
> +///
> +/// Only forms that cannot be a range limit are reported: reads that yield a
> +/// struct pointer or an index, and writes of an identifier or a call result.
> +/// Initializers are checked only in files that already read context, as an
> +/// address in an initializer can also be a range limit.
> +///
> +// Confidence: Moderate
> +// Options: --no-includes --include-headers
> +// Keywords: sysctl, ctl_table, extra1, extra2, priv
> +//
> +// Usage: make coccicheck MODE=context COCCI=<absolute path of this script>
> +
> +virtual context
> +
> +@read_cast depends on context@
> +const struct ctl_table *C;
> +identifier S;
> +@@
> +
> +(
> +* (struct S *)C->extra1
> +|
> +* (struct S *)C->extra2
> +|
> +* (unsigned long)C->extra1
> +|
> +* (unsigned long)C->extra2
> +)
> +
> +@read_decl depends on context@
> +const struct ctl_table *C;
> +identifier S, v;
> +@@
> +
> +(
> +* struct S *v = C->extra1;
> +|
> +* struct S *v = C->extra2;
> +)
> +
> +@write_idx depends on context@
> +expression E, i;
> +identifier V !~ "^SYSCTL_";
> +@@
> +
> +(
> +* E[i].extra1 = V;
> +|
> +* E[i].extra2 = V;
> +)
> +
> +@write_call depends on context@
> +expression E, i;
> +identifier fn;
> +@@
> +
> +(
> +* E[i].extra1 = fn(...);
> +|
> +* E[i].extra2 = fn(...);
> +)
> +
> +@write_ptr depends on context@
> +struct ctl_table *C;
> +identifier V !~ "^SYSCTL_";
> +@@
> +
> +(
> +* C->extra1 = V;
> +|
> +* C->extra2 = V;
> +)
> +
> +@write_val depends on context@
> +struct ctl_table T;
> +identifier V !~ "^SYSCTL_";
> +@@
> +
> +(
> +* T.extra1 = V;
> +|
> +* T.extra2 = V;
> +)
> +
> +@init1 depends on read_cast || read_decl@
> +identifier T;
> +expression A, i;
> +@@
> +
> +struct ctl_table T[] = {
> +	...,
> +	{
> +		...,
> +*		.extra1 = &A[i],
> +		...
> +	},
> +	...
> +};
> +
> +@init2 depends on read_cast || read_decl@
> +identifier T;
> +expression A, i;
> +@@
> +
> +struct ctl_table T[] = {
> +	...,
> +	{
> +		...,
> +*		.extra2 = &A[i],
> +		...
> +	},
> +	...
> +};

