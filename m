Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057340;
	b=YjqOA1hEPLgCADmR5/RJJm+GSJk2xK6tF61QtatD9SV2YZZiTTkyumXJX224jvVIWQN4
	 Y6pis2fnLTMZJI0nP9SdxxmOQP8VZV1W1Fg9v7Baxeo4htCnfhueAjRuABdebwKd8E0sH
	 /LTxL3Qw6Z+7uCtTZPOJBcrqcVpbeLBEbxz7ed3wzTIUviUxGK9gWLcb69s95+aY5Ltyb
	 rPpwOfpHst0Fwz3XDMdVJwz8tvRxiK4iDPqp7wXni2E0dIf0BN+/zOIb5jLiUcNe/fFlf
	 uKagj07Ltq/r54qEPJkvUTGfW3D57g0XbSaqW1pnHp9SmPttMgDpjfluC7aoxViNWYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057340;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=MQT13PYK/5agxigvLaBqfyHEK7Y+m18HX7xoLukOCLc=;
	b=tXIrSjMG8IBupNbo5GUeJKdTKG3Bn6OkenT70O9/vbaGj7OpqJg8gSqVPswv85WFVD2v
	 sWZIiG8Up6m7YEW5bc3Ll+FR6xq1z9Yux7k40vBv/yjzAFStEibt+6KThsSUidgkorPJc
	 45dVn3dqmJ88kWPwnWJpkMDSzO7qXAqbmmBKfBrJM3T5HqmY4f9AGcqAIY42aKoCr8gsQ
	 ON8AVI7fDCx2s9jCM78z7xC5dFWzpIX1KyDby3zVWCsUQ7NyKdZ3Sl9yteu4hOCvWoiwj
	 Nptj1Vq3vPaIaEUYXua1+q64Z4etYg1waBmu9YFbMdZeaothHgv+3eOz+FV7QSF5uUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Vlk9NTA;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8435A606A31A;
	Wed, 23 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8435A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Vlk9NTA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=MQT13PYK/5agxigvLaBqfyHEK7Y+m18HX7xoLukOCLc=; b=4Vlk9NTAoc7+WSLgTKZB30WnqQ
	kA70XgjSvH8g3AyPjjaSadikAXFIIWWojDj0Z6BH2mbyVZoW2zh03aG6bhRbl+Vi/zaj+zQF9CT4l
	B01TyBZ8k+4Pg0Cp/rsDaFV8k2sxnC4gdczncO5pm0WKzMERJQ7r82TP+Wkhfe2OXTyJ14aCva666
	8SzuVQyXyOQPmEOIt9ylUiAEKkzF+mycb4opkjTfZ9OLfxsYOTYJz+EXMf1VxgVqEVIfZKV5KaOxs
	LIgRG4JEjCOc28VpfBtaWYB6bB9ZSOU27OlH0Hp8zbOZISUtA6U2Gp0yX4jB6bqDK8rWWV2u8fGn9
	Jz9d+6vA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSql-0000000E4s6-1bNX;
	Wed, 23 Dec 2026 20:22:15 +0000
Date: Wed, 23 Dec 2026 15:22:07 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Francesco Francesco <francesco149@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Tal Zussman <tz2294@columbia.edu>, 
	Paul Gofman <pgofman@codeweavers.com>, Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] fs/proc/task_mmu: clear_refs loses soft-dirty tracking of
 a page under migration Attachments: clear_refs_migrate.c, fix.diff
Message-ID: <75jst44qcdxjwmb7j33v4lo4p4sqexsqat6kjzvtrqarm2pkfb@kfatstdrlp4b>
References: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>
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
In-Reply-To: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>

On 26/12/23 04:48PM, Francesco Francesco wrote:
> Hi,
> 
> writing 4 to /proc/PID/clear_refs while a page is under migration can
> lose all later writes to that page: the soft-dirty bit stays clear,
> until the next clear_refs. A user of soft-dirty then misses changed
> memory without any sign of it.

Thank you for your email.  This looks to be very much a real issue.

You have not signed off the code you sent in the fix.patch and did not
send it as a [PATCH] following the normal procedure, which makes it
difficult to accept your patch as-is.

This is broken in huge_memory.c as well, but your testcase doesn't catch
it on amd64 because:

/* NOTE: this may contain setting soft-dirty on some archs */
        if (folio_test_dirty(folio) && softleaf_is_migration_dirty(entry))
                pmde = pmd_mkdirty(pmde);

So we need to fix this on the thp side as well.

> 
> Cause, as far as I can tell: clear_soft_dirty() write-protects a present
> PTE, but for a migration entry it only clears the soft-dirty bit. The
> entry stays a writable one, so remove_migration_pte() installs a PTE
> that is writable and not soft-dirty. The next write does not fault, and
> nothing sets the bit.
> 
> It is the same problem that 0bd74db2c585 ("fs/proc/task_mmu: downgrade
> writable migration entries in PAGEMAP_SCAN write-protect") fixed for
> PAGEMAP_SCAN. The clear_refs path still has it in mainline.
> 
> From reading the code, it became visible with 055267feaecc ("mm/migrate:
> preserve exact soft-dirty state", v6.9). Before that, pte_mkdirty() in
> remove_migration_pte() set the bit again on x86. I have not tested older
> kernels.

That's where the fixes line should come from.


> 
> Reproducer attached: one thread moves a buffer between two NUMA nodes
> with move_pages(), another repeats clear_refs, write to every page, read
> pagemap. In a two-node QEMU VM, x86-64, 20 seconds each:
> 
>   7.3.6 (Arch)                  684709 of 20193280 writes not marked
>   mainline 204d9a62039b        1038076 of 23494656 writes not marked
>   mainline + attached fix.diff       0 of  7909376 writes not marked
>   any of them, no page moves         0
> 
> I first met it on a normal desktop, single node, while the kernel was
> compacting memory: about one lost page in 4 million writes.
> 
> The attached diff makes the entry readable, as change_softleaf_pte()
> does. It was tested only with this reproducer, with CONFIG_DEBUG_VM and
> CONFIG_PAGE_TABLE_CHECK on and no warnings. clear_soft_dirty_pmd() has
> the same pattern, but I could not make it lose a write on x86:
> pmd_mkdirty() in remove_migration_pmd() sets the bit again. The diff
> leaves it alone. Feel free to use the diff in any way, or to fix it
> differently.
> 
> Disclosure: an AI assistant (Claude Opus 5.6) found the cause and wrote
> the reproducer, the diff and most of this mail. It was hunting a random
> failure in a test tool of mine that uses soft-dirty.

If you respin this, please send it in the correct [PATCH] with a git
commit message, and fix teh thp side.  Also, the comment from claude is
way too verbose.  Have a look at the rules about sending patches against
the kernel.

If you'd rather someone else fix it and get a Reported-by: tag, then
say that as well.

If you don't answer then we'll be forced to go the Reported-by route due
to the lack of singed-off-by tag.

Thanks,
Liam

