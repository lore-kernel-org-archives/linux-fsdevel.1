Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861867;
	b=jomgT8BTcGjmJYnSml8H1ByVY8rKrH1WlFVmxnEHRYOCHXwNWXZy11OgDeIbfmw0hKMB
	 yMmto4uhHNlbIQXlZRNuuhHAUp/85it2TkM5ofiMdPLRRoC8kFSwYb6KYCggvWGUayRju
	 KgillL7YvYAaBY1fz7UI9KXfkY85t2NLc0lBqfbsh7Ac4f9mI7flW0TxoaFWUjxsWO16/
	 v6UaGBghs0rulEbwrnqNjfA94XTm0fn/xVifAYfjH9SStSbT0OzpGUxZvPUfzp2SIciGt
	 KHIVqZa0k8W2fM3taKbRTIqVz97K6IR2udmGXwCAdMV07YCZThQkQ0kJhnfM48yFqsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861867;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=S9qddiVZX0d05sfSEQXrgPrKXnNTyoSB1uima/RePls=;
	b=uuTdGwMJVTGr8cWbM7UncP+Dmx/OUSVIHq4Z0b+1nNfRIQTqa+dFAbQdlVnDP7ZLVH7S
	 Y68TiNzHnPa7nEWCEDwz8wTx2pRTTdkrdyJ5YmX2pLtTKz9hB6KOyMzliU8+k3lW7Iw2J
	 TeSpwVZIJM0rBjxeqisp72ZKgxmlFumBECM/XeIpKVXPSeKNr4Zi/4ZFGAlkxk0ZkJqQc
	 gASnDB9QEGEy0JN1Gb6Rom4YTE6bDj8cwVtiDKS8r7GD9psuvlypHH4BrDBtZTR06Ryr7
	 Jhi2TlSlfIpMZeHixbi+WM3A1BmhEQysb4qYfRxxS+37YohBPXU49sbn/lS9HgYR57A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="D6eLGEG/";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B900606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B900606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=D6eLGEG/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797861865;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=S9qddiVZX0d05sfSEQXrgPrKXnNTyoSB1uima/RePls=;
	b=D6eLGEG/UVAAC7V3xmf/Z7ZiihiSv6l6T0pa7D9Dc1fnvr1AQVmGga1tiM60LUj04zVajz
	XcsdMurE9x0nyo+385AgDDCl+KpcIf19SeJIFtyrsXxiXSZViKsshdA1RQgfmplmwOtwcA
	BEuOjNA7z/yUv1JeI3oW8vN8+hMfbj8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-452-h7hNLzmpNrOg78-EchdptQ-1; Mon,
 21 Dec 2026 14:04:23 +0000
X-MC-Unique: h7hNLzmpNrOg78-EchdptQ-1
X-Mimecast-MFC-AGG-ID: h7hNLzmpNrOg78-EchdptQ_1797861860
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 909D818002E8;
	Mon, 21 Dec 2026 14:04:19 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 86C0130002D3;
	Mon, 21 Dec 2026 14:04:14 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Mon, 21 Dec 2026 15:04:19 +0100 (CET)
Date: Mon, 21 Dec 2026 15:04:13 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	brauner@kernel.org, adobriyan@gmail.com, avagin@google.com,
	linux@rasmusvillemoes.dk, jannh@google.com,
	jaime.saguillo@gmail.com, rdunlap@infradead.org,
	alexjlzheng@tencent.com, riel@surriel.com, shakeel.butt@linux.dev,
	kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH] proc: print signal masks a word at a time
Message-ID: <aykx3dWY0T2ka5DH@redhat.com>
References: <20261217184647.3297903-1-usama.arif@linux.dev>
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
In-Reply-To: <20261217184647.3297903-1-usama.arif@linux.dev>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On 12/17, Usama Arif wrote:
>
>  #include <linux/types.h>
>  #include <linux/errno.h>
> -#include <linux/hex.h>
>  #include <linux/time.h>
>  #include <linux/time_namespace.h>
>  #include <linux/kernel.h>
> @@ -229,19 +228,8 @@ void render_sigset_t(struct seq_file *m, const char *header,
>  	int i;
>  
>  	seq_puts(m, header);
> -
> -	i = _NSIG;
> -	do {
> -		int x = 0;
> -
> -		i -= 4;
> -		if (sigismember(set, i+1)) x |= 1;
> -		if (sigismember(set, i+2)) x |= 2;
> -		if (sigismember(set, i+3)) x |= 4;
> -		if (sigismember(set, i+4)) x |= 8;
> -		seq_putc(m, hex_asc[x]);
> -	} while (i >= 4);
> -
> +	for (i = _NSIG_WORDS - 1; i >= 0; i--)
> +		seq_put_hex_ll(m, NULL, set->sig[i], _NSIG_BPW / 4);
>  	seq_putc(m, '\n');

Reviewed-by: Oleg Nesterov <oleg@redhat.com>

