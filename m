Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605035;
	b=1vzyIockhFVCz7OA48ZB3hHKpuP8tJxsqVN5/gRkcbLlYz/a3ejTx4TE7S87LQtxKw9E
	 pC5qmUIyyuS/phwxZ/odMkCORqB8p139hYcZdvDTavy5QIbeefqsJn/2wlzTfRqKtuHMZ
	 pvX6RAAum+kRmjc9qLfIgNl1P5zcfg7/mpjGHON6xIaJ64fnokK4stSkTgeOrhQKNQtp7
	 wWoVOuGYsTW2LLhRzQ4di2sXpaAtCAqPPFJqAn2/JNLrQNAzYfAOezQEvKRs/omzsursK
	 Yyj8oDhcdsql/5gw4NjWDlVWvjV+GS+OjrwH9tqDPSxgM9PWsrDVUo8wCyRp6uxcg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605035;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OwvsAnX7C2UvmLMGnjs5F2ev7ETLcwY1iYggJ1DguzM=;
	b=CoWCCS4ut2gex6Le25bg4uGNCikxDSs9qi9n8iH1BoE98XJWdGwTDMXzdavpznohXq4F
	 0MH4l9khFSAhU0uMn5fWtbY7P4367xGNgfjovbOAK+/dQ4NbaXJUq7uz1pL0Ns6XG+6C8
	 TroCFKGBysej7wnJV+W3cxyzBKhl6EBJ0IKqX+3czh65zWouItLtMF1i+BHEU26dUr/Tt
	 jltiayiiWFRFIh9OuP3ryGx5lpcX/EcWmuAtypQvI9IOpCKZagZp4er6YCa8HGV1kBvKL
	 p/PGX3gLPlkiYUIZoJlSBWT9m+VjOX3hNXdtJPpo2E6p5jWfYU9YkAxufHN3CEBNb0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iU1yK8Fm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E81B606A31F;
	Wed, 30 Dec 2026 04:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iU1yK8Fm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746581F000D9;
	Wed, 30 Dec 2026 04:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798605034;
	bh=OwvsAnX7C2UvmLMGnjs5F2ev7ETLcwY1iYggJ1DguzM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iU1yK8Fmt0EvH5XnyePuLw4n9gW00QukfJGYgrEhuD4rgKh3GuJjJV8K0pf7w3swg
	 Vmzu9+2IitlLavf6631wwCq5IohLeSSf/OOyVgk6QydPO2gWLWnIb2DlS8cgAwH0c6
	 Ob+MNu9Wbdme/cLicU3CxKjtv+XhDX8i11dUK4QU=
Date: Tue, 29 Dec 2026 20:30:33 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara
 <jack@suse.cz>, Vishal Moola <vishal.moola@gmail.com>, fujunjie
 <fujunjie1@qq.com>, Roman Gushchin <roman.gushchin@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/filemap: read ahead for mmap readers that
 move backwards
Message-Id: <20261229203033.4d4cfd810bffaa77d05ee4ee@linux-foundation.org>
In-Reply-To: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 10:53:08 +0800 Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> A reader that walks a file mapping towards lower offsets gets almost no
> readahead from mmap faults when the mapping asks for it. Both
> MADV_HUGEPAGE and MADV_SEQUENTIAL read ahead only towards higher offsets,
> so each fault of such a reader reads just the part it is missing.
> 
> MADV_SEQUENTIAL was slow for this before 7.2 as well. MADV_HUGEPAGE
> became much slower in 7.2: since commit 0b9c0aeba938 ("mm/filemap:
> count only the faulting address as a mmap hit"), the PTEs mapped around
> a fault no longer count as hits and PMD mappings never did, so a
> backward reader's mmap_miss passes MMAP_LOTSAMISS after about a hundred
> folios and readahead stops. Each page after that is read on its own.
> 
> Patch 1 fixes the regression: a descending VM_HUGEPAGE fault also reads
> the folio below and marks it, so that reaching it reads the next one.
> Patch 2 reads the window that ends at the fault on a descending
> VM_SEQ_READ fault. Both take a fault as descending only when it hits the
> last page of an aligned block, with the page cache filled above and empty
> below. A backward walk enters each block there, random reads seldom do.
> This needs no new field and does not look at the page tables.

Great, thanks, let me throw this into the testing grinder.

Thoughts:

- isn't MADV_SEQUENTIAL a bit of a footgun for this workload?  We
  don't say as much but it's assumed that this means "ascending offset
  ordering" and that's what the code does.  It's proving so tricky that
  I'd entertain a new MADV_REVERSE for this?

- read()/pread() exist!  I'm not sure what a read-in-reverse pread()
  access pattern actually looks like but are we even testing for that? 
  If a new MADV_REVERSE seem viable then perhaps a new
  POSIX_FADV_REVERSE is indicated...

