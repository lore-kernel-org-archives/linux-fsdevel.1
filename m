Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262343;
	b=UHRVbaKjx2m3FSDpHIwoW7Ez/JAJsidkJ3cQsHzt3iowgCL5pBS2xLqXE//Aycz1o54m
	 UGxPbxrZDRhmcbqG+ZYx/5bpEbfKTxQwYTFGH0YQhvUaP9QDN0/jv9qpk/jvrKDkBjMJh
	 /Ao+EJD9ndBykcc416q8gAx5+3n7V+oxHP/UJXl6JzB/zpvQc1Wl51nFhWfBWyqKPJTcJ
	 RvndgW7uIUMqS93eroBi99MHMjTCSGivDoGOmXFG2erhd6mQKosK4JwiOfzTz6DfesW56
	 le5+x2JAyo3wkEQpK2hhy6QV/7sfWKHhcT0aMCDuIeRuCxrJ9FEh9jSwazvPC3GznDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262343;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c89Jm1gH/1YqqkHZYIXv1JQLA9cHrkCO1y/h328vnOM=;
	b=p/QTeMmaiB4ZwSh4l/0FgxATE1N5yCKR5AzkLulq2pyPjbpN72pm7iFu+/tO0aZFqQrd
	 qHewoAthp79z4F1wEvu0R+5SZAQ54hp16muJ10mCuCIlo/y5x2hYpejjNQ773J7ATitDq
	 OclP2SiQwKNGB25OJQGDTUDAaD7f/zfniBSbBuUlanNouTKTZ0k/CA0ieImtkmUrzVPpl
	 o22oX/U/CgMoMpdWVP3wrhcxMTETcuQEg01oNF8EAkkx6+82jN2NtuKPZwyTubDxt2k2T
	 /no7h208ru3Z2kc0IEpp6KRw0ogDy/tcWgYfX7QiQjNnDaS2ZIbSHa6qoQRbVsQpSdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hnp7FTBP;
	arc=none smtp.remote-ip=91.218.175.147
Received: from mta0.migadu.com (out-147.mta0.migadu.com [91.218.175.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A6C606A32C
	for <linux-fsdevel@vger.kernel.org>; Mon, 14 Dec 2026 15:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A6C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hnp7FTBP
X-Envelope-To: linux-fsdevel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4dJtMqCVBpM474tyvDTWtVsF6wGfRLxmul9iPIxLNVQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797262339; v=1; x=1797867139;
 b=hnp7FTBPmwhPUbNe7EUmPvvbDlqm7M7bd/77i1/RqNbLwEr512GzLBqF7KSYuU3/g/uVHiMz
 wb/2mIhKZLCnjuRr/yw/wEpgfRze/yC897eu1NOiHWNOCWnwQGpjy5AWvX1y5Blu3Dpe7ROm/tL
 ZvFl6oaZ6kgr7mFqb/UVla6U=
X-Envelope-To: linux-fsdevel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5241e7974b6e7728;
	Mon, 14 Dec 2026 15:32:18 +0000
X-Mizu-Trace-ID: 5241e7974b6e7728
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jeff Moyer <jmoyer@redhat.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-aio@kvack.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] aio: overlap the grace periods of the kioctx refcounts
Date: Mon, 14 Dec 2026 10:32:10 -0500
Message-ID: <20261214153210.3815102-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAJruOm_WbGhF1vM+T1NCQgPR10YOmohui1rObaDHxKs8sVexvw@mail.gmail.com>
References: <20261214-feat-aio-kill-reqs-early-v1-1-927b7ae7d7d5@linux.dev> <CAJruOm_WbGhF1vM+T1NCQgPR10YOmohui1rObaDHxKs8sVexvw@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 10:01:24AM -0500, Jeff Moyer wrote:
> On Mon, Dec 14, 2026 at 5:55 AM Qiliang Yuan <qiliang.yuan@linux.dev> wrote:
> > [...] LVM tools set up and destroy a libaio
> > context in every command.
>
> Why do the LVM tools do this?  This is about the worst possible way you
> could use aio if your goal is any kind of performance.

Each lvm command is a separate process that scans the device labels at
startup, and lvm2 reads them through its bcache, whose default I/O
engine is libaio (lib/device/bcache.c). The context therefore lives for
a single command. On lvm2 2.03.31, one "lvs" does:

  io_setup(256, ...)
  io_submit(...)   x5
  io_destroy(...)

The libaio engine is there to read the labels of many devices in
parallel, so the setup and teardown are paid once per command. The same two grace periods are paid at exit by any short-lived
process that leaves a context behind, through exit_aio().

Thanks,
Qiliang
