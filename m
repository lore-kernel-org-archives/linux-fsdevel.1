Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376243;
	b=L5T37oot4VgSCmDlggFqAzS+3MSIdYX4Q+YX41r0oWfj5+0t5FYTpexW1tl2y0rhK9dP
	 HcnHZr++gQnB0sJpqTls9z4V2o6iqpeb+bUt+c4aM3znWSUQQLovCooirS89bVLxsGkUF
	 zi1jKPNjXsPPGdNGpMpAUJRZllogEGEr8OArU6VH1P0/H7RyVBYeZao5JUsJ6wf8Cem8s
	 UWfPele5BWGV+AwPm8+RYFZ3xfvW/jPe1XDYfRhpua6OL7k2QHp9wD+OkwQr7nDx7tNMH
	 VHz8+QOBER0jjGpv8jWOMkUWmeAhANZlGz3cc4RQYPyISiPEZHbrZWkLeSFMNrmshfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
	b=wCsSQhQNGiZ7tyv/DIdhHbkDcK8WcSBC86diqO7h5ZSyxioVUYgsWChZD7z8KuYhZ/tQ
	 pkBZRXpaYd6CLQuSrlNPEkqa+aSu3mAjaMYz2Lp6qcE70rQy3ywT3H0OZJ7cDet7+vR/0
	 sh85tJvIgmAUJJWImpLFcDtYT67UjRD2N+L5rzkFoTCuAczsYY/DvLOM8GkXwK/dvljZ2
	 rW8BRCCw5DWsuoFdU9/lnnv1AiSkn+I5S3QHnqIGfmu0N+M79kDRAPC8FgaU8utK76LJb
	 JAIxVmcZ4dFlbAc4PvfWJhZnZ6riBOtWCZbqpUUrjIf4dSJ5lH9Q13vfwqGl900OO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b4+ndRH0;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F599606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 23:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F599606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b4+ndRH0
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923f3cc84f5so10066706d6.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 15:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797376242; x=1797981042; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
        b=b4+ndRH0qAgEuKFFVOyKFNuiFu7Pypw9ooesLPVsx9Owfoy0Bwfoah8z4TMEUZXhWr
         AH2sAANrD2oOVpj/ZWdnLLbyHYn+kw8FRf/cKsZXeesvOA0w23bLPekJ8fuLcJnVpAGB
         HqUNM9WKf5zkLVANXF+0vSA3miYPVbdzghVsSxHBWRryBzpLEnEKZNXjxZb0QseBPM1J
         uONaIinY4voF7a7LuiMwcZ5NYRDLwdzizt6m8lZeSUMVV6j71h4UGg6+CKPmtpEZwTw2
         fgsWWH9IUF4aV8xtk7+moY3xSh9ecq3sl+Vhh0LtC3UWgfpKufvdST1CEYT6Xk2i1LgM
         EIVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376242; x=1797981042;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
        b=hML0sqAbicXUqxEDdU1ojFhtd6c4DqNj8E2uPgBqxc9t/hYB2LuWTpuWxKBbA4sWKp
         OcJJywklysTa81bwNzKuo28pL4FOd8/Hj5N8I0weAhs6WXSRPMfpaTfcvtHsOYze6qTC
         jJ/gXfhe6Qejc5SRsuwXzw8CwYepyqJDJF8owKsxAxX5ezi4h+e5sqrY1SaedvdKSSOY
         D4sHdu4+EFSqiUqvJcGzNI+WHcU5lCSigAQB0sbj2fzNJKHbw34BSU/ofH85U6w1LFrQ
         KcxnzVyi+v17I47NpxH3SzrQdVj7q4yO06KjfD1gPt40TTt7B+Y668b2QMO+T9hLNulM
         hdDw==
X-Forwarded-Encrypted: i=1; AL+hErHvh2/3C6ILrAwlDmyw1ctRUgEmnGsXmU6A8zsp/5QvFPd6RVq4u3+yo6/TCxbPQVxEHHdytYDAKts+uk/o@vger.kernel.org
X-Gm-Message-State: AB4q+uG5pRP3Zn4pJDMnRktiNFVYW8kPgRIo7vN+LilUpXFkb031aaqO
	G2IUQtznImTAJ96MXi+u2NbNeTnpeif6xVtpZujLUnXV36XjnIZAJV6wXhkcBpH7KgE=
X-Gm-Gg: AZFdTZcJ+zjd3kGpK6dPplfhkLuEDZlIUupi/qbhuSmnDVlWMpCp1yrxN/fbD+7jyen
	5lpBB8xkT+DTA6sc92kqHNQvGvoTNz+UZ9K8ngFNpDBfoUzVdaL1z6plmCsdMyD8ztf7gnPC9VJ
	ym2edALuj+20cxuCTosTEcVzLcVD/dXYu1wxbTej2COBV3wyklnKpB7V4Mb/LQ4XsuS38odDh6M
	0R4jQFWMpooLkc2zjMNCIqzRrehQNJF3qJCeeN9Mq2bCT1WdNn/FfjRr7GAtH9BAhMsi2qu9G6p
	mWajNao9p5BFLOg9rpR6XMmA8AuZ18IbP8QLKaljWc8VyCAJGvmJIcyLw8ZB41/x8uDpczaDn8x
	9HfTCVUKmbd/qomhUvz1W++0ip/xpHDFntlmpj3UkQwR7hTgtVcWLvLj8p0QSsxNLL0OlcrRcdf
	F/6lEz9L7i0sO/4+j/IZ9JGvOhT2Yp9cGpmdmlNGsbUJl+gasQkJ4qGH9NXsUnLcSdk2sFjt7nk
	fwk1OVyXavtZbJrwwwmSkG3LlIS2ci0uzD4ZsHXVe/FU0TRYFtRYWr5U6f7gwedxthe488ctSLF
	T4hCcGjoDzdFT+y3zljKGFjX3/bHyPU52DDZyqcJ3b8My/O46UCZXy5U3kftmxYHZI6czyZP9ui
	3gliEog==
X-Received: by 2002:a05:6214:46a0:b0:921:5577:a429 with SMTP id 6a1803df08f44-924364b1a28mr11177726d6.6.1797376242190;
        Tue, 15 Dec 2026 15:10:42 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be14csm5650586d6.3.2026.12.15.15.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:10:41 -0800 (PST)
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
Subject: Re: [PATCH 1/4] mm: support PFN remap mmap actions on nommu
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 18:10:41 -0500
Message-Id: <179737624109.1830275.8748936692473404601.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> Commit ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
> converted /dev/mem to specify a PFN remap mmap action rather than invoking
> remap_pfn_range() directly.
> 
> However, on nommu, mmap_action_prepare() and mmap_action_complete() treat
> PFN remap actions as unsupported, issuing a warning and failing the mapping
> with -EINVAL.
> 
> This is despite nommu providing remap_pfn_range(), which simply checks that
> the address matches the PFN and sets the appropriate VMA flags.
> 
> As a result, mmap() of /dev/mem on nommu, which previously worked, now
> fails.
> 
> Fix this by having the nommu mmap action handlers invoke remap_pfn_range()
> and io_remap_pfn_range() for these actions.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
