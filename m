Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512865;
	b=vSEvm5nuESrI8ei4p29ICCvKs6VLIgzSNU/WLdvgfl5uzsu4hiMWgqiQ1XwDZ9I/IUR/
	 sh/1fum5IQhe/iM1Umn2qaMQCHuRmg4uDoa6C6uOiN56GAtTNyfLNgCGfkV8nXvZzJuZp
	 XZ/tTeswGa35FuoQvUH4Yu2v2bA/g8etUGiAm9VLfuTT1hNmAFudxNX0hJifO8JqEy9Nn
	 uj3sVGtqNrTO3CdRtrFGKXFuH1GsDqPLOax1PzOvDlRsnYKhqgZ4NxxOKaJvle8FEsYHF
	 hdNxWIR4UmYn8tsDAVQ7ekUCg/IcJv8a6xMlHBSCWyL3Li+gZThEV19jrnkbEl0EiGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8+EwxPIuCAPwA6Y6veEeZLaUYsvwn5lQFGxIbT+JGMc=;
	b=zhfN2NFC6rlhg+N62yGLY6dXDvoVP7y+zPDvE+OjkbOPuR/+jJM5HNkXmBTGMPQjyI0o
	 Ty13OYvOlwb7kTI+FxDyHNr1c786tLNeA9Kn6L5oCm6OyzKLknos5Uou9LObbAle5El6W
	 g0/ABlEeiIna8q/dcSJck2dM9YG9I8ppzdAuzahzaax8ZTpTlRhUiN8Aje07DWyhXlIi0
	 v60wf0I5kjfx4Avw0fKWCtE/zbylcNx6vBrxxeLKlcTADNm7uJzjvfQ1V0WIlbzoFEnQa
	 eYL8uMhgqjf7plSGk3/Aj+Vnu1JM+SlJ1ipMCZW24rdaLi35YHQOszGcoAx/lMcfWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.cmu.edu;
	spf=pass smtp.mailfrom=andrew.cmu.edu;
	dkim=pass header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=MGtovB50;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EEB606A31F
	for <linux-fsdevel@vger.kernel.org>; Sat,  5 Dec 2026 23:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.cmu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrew.cmu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=MGtovB50
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9217fbf97fbso23410576d6.2
        for <linux-fsdevel@vger.kernel.org>; Sat, 05 Dec 2026 15:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.cmu.edu; s=google-2021; t=1796512861; x=1797117661; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8+EwxPIuCAPwA6Y6veEeZLaUYsvwn5lQFGxIbT+JGMc=;
        b=MGtovB50HQJk/Pnh2tvrIwL8ImAJ6K2yospAf4WbccPPLtZwfvQiIBZkLUO4LPCFwH
         Ts4uA1C1S+IfV5ihq+5ZHBHC1LZVy6fqSXuEggjpNGAhU4WLMXoJ/isLpNkg+1NhY8gc
         bJOsUoQHsiph2jOpxpvn6E0g7VYQ44G7s1d6/Lmqx3Jg4C45miy0KWmYy12UM4lWuCTI
         tkJpaShBnT2BU6JrfcWW1DOCIwBxiH7kkr5mnpXGZJ/69xsfxSnTHpQjwijY62nabCzU
         QJd254U2GjUW5t5GESEKZ0IrWZZ+d6afuL0mY9eVKEs0Ob0urEHODz3OGRsUE1qH/M4y
         9idQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512861; x=1797117661;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8+EwxPIuCAPwA6Y6veEeZLaUYsvwn5lQFGxIbT+JGMc=;
        b=T+TkElbETn1vyPZfjHAtuLX4L8lkTkwTpiS3MUYn6/icvAFf4geexVWuDavP1XvGis
         RA7Z4MzTDx93XNgcrwH4sXHqZN7tPkuZdpDHXwXFFyLCAY2+w28IhfCcWDQ1bZAUoN8T
         dqyo7D8jNBm1J0wb65lnN8oAIqj58ofRzXlRvlNdnrgiPR5tInDNHdtxUyi8KlHZxxnW
         jSXL37VVAr20e1otzTxFaA7NBJt6pK9AeURXPXe1FGWq71lrfhfltcMVB9l1Rdt8kR18
         t7C+NlPGOs9DNr7x6P7/rTiPacb14JyKVhhTDYxvqcan71yVwxHgXLBkASKQAOo4DQrE
         6KwQ==
X-Forwarded-Encrypted: i=1; AL+hErHj1mAKHx5bqPts8FVovDz3rtUtwPwAEcFcFEHaqjFBLw6r5WELUu8VfqmS6q9xyNf9qPEzTzDCZBMiXVxt@vger.kernel.org
X-Gm-Message-State: AB4q+uHZnvaa4Wu5AKa1sOMnG6jynuLYTMWDygPssXPYAyfWSvga+ZkY
	7kvqAzubYs14zJq1zGYx96gWOvWZYfJT7GwgYhq8drYpXNgjosF5Pid2nIPqPSOl9MnqlBchBOr
	n5H5COA==
X-Gm-Gg: AZFdTZe9Z4UgHJlXP1n8efPlQQvGOD7kpxn02ebsusruFQIPwO0mHWffx+KQak+TDdk
	xUpDwWWFNRhVUPCYGDUaLpwKdlky+ULTp5urKtixP081Fxez2BAXsUf+hJqIAQv6hlzWtcEuNST
	hR0rMXQsYgd3lg4IXnuaQcIxpRqa5/S/tOXpY0VaEGD4Jn391YLZ6oZQByMPu/bFQuMljmaBVlP
	MKkD/NrKhhiDv5gTyG+/uepPVDQ3TNWwKOsNGTjPqdqPfSL/7M0BIGYBqGXBVhYE5vA2X0g+8w2
	p3AY9TL/r3ZyNwNbRADL2DGj/Laa0s7pZpdvr6QcjpToJi/DwNmYRJGHEfmk3kVGnbLIEpZ2oLe
	7MibCtWwjW55nmhH+VnHXGzozygaZdln0WDJeAIPfh6Vw3ihAZgKtHTa0pfZkAJn8IqpvNRwnYH
	n9dwB3FgY+PDceHRw4wi20tmwyTQpTEjgcTiaPGJCV2qkEetXDT+cfrGZH4UCQmXllkfc0EFGA7
	6gpCQuhLwsmualkdW+yn/cGXzPI7w7KF7eFmCW/s4VQfDq4PjLirbVOuvWTjl/vSJUIEfafxNA+
	/xz/oqyLZdKcDru9VarMu8Np6sHngfEVaqfIPz6MmwlCsT4j6H39tDsodPsgpLLN0jivzw==
X-Received: by 2002:a05:6214:c47:b0:921:e107:72b with SMTP id 6a1803df08f44-921e268681dmr99356536d6.47.1796512861547;
        Sat, 05 Dec 2026 15:21:01 -0800 (PST)
Received: from cs.cmu.edu (tempest.elijah.cs.cmu.edu. [128.2.210.10])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a4e1fsm53615976d6.36.2026.12.05.15.21.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:21:01 -0800 (PST)
Date: Sat, 5 Dec 2026 18:20:47 -0500
From: Jan Harkes <jaharkes@cs.cmu.edu>
To: Mar Dominguez <mar@talkjune.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] coda: check and serialize Venus replies
Message-ID: <20261205232047.fpt2h26fsn4oamli@cs.cmu.edu>
Mail-Followup-To: Mar Dominguez <mar@talkjune.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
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
In-Reply-To: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>

On Sat, Dec 05, 2026 at 12:53:48AM -0500, Mar Dominguez wrote:
> Three fixes for the Coda upcall path.
> 
> Patches 1 and 2 check the symlink target in venus_readlink() and the
> pioctl output in venus_pioctl() against the size of the reply from
> Venus, instead of using the offset and length in the reply as given.

These sanitize fields in the reply that Venus, our userspace cache manager
wrote: readlink's count/data and pioctl's len/data. In Coda, Venus is part of
the trusted computing base, it already controls the reply contents and can do
far more damage through the filesystem semantics than by handing the kernel a
bad offset. So these are not security fixes; at best they are robustness checks
against a buggy or short reply from Venus.

The checks themselves look reasonable. But they are not stable/security fixes.
Please reframe them as defensive hardening against a malfunctioning Venus and
drop the security and stable-backport language.

> Patch 3 makes coda_psdev_write() hold vc_mutex until the reply has been
> copied, the request is marked done and the waiter has been woken, as
> coda_psdev_read() already does.  Until now a waiter that was interrupted
> by a signal, or that timed out, in that window unlinked and freed the
> request while coda_psdev_write() was still using it.

This is a genuine bug, but your description has some inaccuracies, the
one-second timeout is not the trigger and when CODA_REQ_WRITE is set the
waiter's flag check breaks out, so there is no free window there.

The real trigger is a signal that is handled after the request is unlinked but
before CODA_REQ_WRITE is set. It triggers an oops on a second list_del and an
UAF happens when CONFIG_DEBUG_LIST and BUG_ON_DATA_CORRUPTION=n are both set.

Your patch 3 closes that window by extending the vc_mutex across fget and
copy_from_user. Putting copy_from_user under vc_mutex adds a new lockdep false
positive wrt. mmap_lock, but we already have a similar one like that in
coda_psdev_read with copy_to_user.

It does introduce a new lockdep false positive between vc_mutex and mmap_lock,
but I looked into that and both are in different mm address spaces as long as
our userspace cache manager doesn't try to recurse onto itself by opening files
in /coda, which we obviously avoid doing.

Jan
