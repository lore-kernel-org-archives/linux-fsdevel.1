Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647497;
	b=SR7yWet+8uRjIswcOhT+Et9TWWxE6w/mYKlrOqkdeYYE1VFll98uCWtbw/bxfJLzFJwD
	 UYV92inFINy//dXJGu3HJjKRDOZn8swNHSyN0G7dnioHvlTbGjzqmMB+IP66p1NIBsvuU
	 DphXbc8qA7a4NIiZysOBlspOIFpLVIUWQ8Tob2YDo9i+gYhVEDbIzqihK0+kvdeyM1WIj
	 Yt/lzWLyoc8fFxmNo9N93tIfivP01Cj/F4p4BRzwGtliVeVrzlZVVbW8M3AGjDQnrm9Qa
	 qc9zhf2u+fml/nRi7I/Xf4Gix+isl+IwIyxgQhU+XUODD/Qp11aUQXj3earu3Ko0VlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
	b=to8rDPP1roEUZhCOPDHZ+sO/S0sQwPi15ux3ApagKBOSTj4mcg0zVA/XdTw/LGIUXmrl
	 fYJdAf02a3+xM/aQ9h1/zTBoQf7snt7OPBXJBv1jhuXwdM24pVXZtve5GrdptGpLMgWdp
	 cgqpqfC/+u6d773fnzYrF/nKp2CF/suM6o+fU3MLQf0yO2IUfVk/vmzD12iGILPchAUkk
	 KA4fM13eex6MCWemSyBZUkpTvFClRId9+yN9kF+zrBatpGOYZ9i1EQEhkEz+a0t6xOTIi
	 he/CKhgoUt7jM2ldcrdQfjaKYYod4+4lUgA3d7fEjknkn1UEmfjhX/2qW+xWX653vpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtUEwq9y;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552E3606A333
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 02:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552E3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtUEwq9y
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d2f3d65dso23510626d6.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647496; x=1798252296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=mtUEwq9y0IfSCrGwTCGe7cIPVr4tedz+N6F2dALvPNy7he6cCb6OqZdSQMC4ekQeSX
         MU2SgT892O7weQCsNgWkDlQjoRwryBStUrDrFU0fwUxWk10JImKn8kUOintA5woYpigW
         ebb16Ixyr6lg0i4b1QXkS80WQm1VieXzLSmodoxybnzv2ucPLm3BdbcUj6FjzHBMqugY
         c85xPZprhoVmh0XViXLtUuS/CnVgvR5sxF8jYZfm3+GnY1i0HEUCqXQjch9p/hBsEOrl
         pWAmXj28orp4o096NGGH6Du09SebAM2nQQGa8zFjD+0j20wU760jHMnEk8FTbGSzxwrc
         wnTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647496; x=1798252296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=Llozkh1gumlHIvIwS6IPnVJVx7E1W6yTg64AAD5Rb7E9IUR7Pdz4nRnEL+Y+VX02wE
         wYiroyD6zzyLgR1lElQT98wFFQqkG54xqwjFxNhALq44d4DApux4lMgwZQ+61yxvGknD
         p1mA+palUrjtM/RtO9yvM46M7tSEVGhT4W6hYU4fAqn61zT2YH16BTsMb5Ka9NvCp5UC
         11mEXod1HiEHC7WRt9wRRf+F4sSmHKjgXyZyl9g/085ptMrVPoZC5AlwFfmcctCQb8MW
         eq/FCihH5ahCAF9zcmAEudYXpD/1nstzuXAIot8IWJAMcegTDXkNY+gdv2CR+CgDjTKA
         oeEQ==
X-Forwarded-Encrypted: i=1; AL+hErG1w/PpnnEnAu5PkYkd0eQKgRVna08Q/3UeS6sn3TCcgkfFQacFASD6qTFnDC4TVaIGsa7sHyWbkB1FgkCA@vger.kernel.org
X-Gm-Message-State: AB4q+uEkhQqmYKrds6LsxExzmHY8L8EMZU4K88ASo6lsl/CfsAHnZNnn
	kPgtecAQa68Mxccc2AZKLq6gVUNfwNbv2NIc5eQF4UHNgE98Nm9MyH0U
X-Gm-Gg: AZFdTZfSgbUPucWcGqN8LDgQveBGeSdBhWj4CY9nuwaThtk1jFJcgJO3S4Gi+33sDCi
	zWoUv7ZUCalBx799sX+T2MU2nCQ7sNTNVvCb2kHVDa1BoeG7YNO/G1RMf5cqckxmbKvcKpz3dQS
	VC3CrShxDo1XoLTEXwPprNctKNCQS+EL+axYkPVZOZ4cOXpk4uRXUvlUhYNAZuurXXpaupbs0CN
	H7608pV7Jn9JBo6+K0d46PikeLYvCz+0BsnNdCiovohlhnMOJdZx6HOtjmyqtDfLLoO0MrwcPoM
	k4H9S21KkLstVsaaLK5//6uuMOWvbWa5BygGc/Y3r1+vE2IX0UTzQtdG0dP4MkD8kZ3T/sPqyVk
	Ov0WMky6FKv2RlQi6fnB2qQamg1h2Bm1gRanuKU9dZQbtBLuZBuu+5jD5Xxx2SDErhaKEHD8MIJ
	iady840VGf8XLyAc1OiUT60BOZX7ireA+9v2ywgTK8nH0iCR5LSbHr86KxW3Ne1R2FVJPV8rG5x
	xGu+1CJvn8YkKBplJ8zoviyShh7RukW6Saq+edXMy9LQX13p6tXUOgH/jHW59iY7bC/RC4AVlE7
	durBO34TP0unl4GQqdr5BEPfHGoOIUonAHHrGosa6lun1B0wO8auZOQPx1jui2dyNq4Y2WMXd0V
	HSr3N/5+aEmm0UJX94kf8HiIwag==
X-Received: by 2002:a05:6214:e8d:b0:924:4116:8098 with SMTP id 6a1803df08f44-9246ed9d01fmr8955666d6.37.1797647496260;
        Fri, 18 Dec 2026 18:31:36 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef227cdsm2829876d6.16.2026.12.18.18.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:31:35 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Cc: Roman Rus <rus.roman@gmail.com>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
Date: Sat, 19 Dec 2026 05:31:33 +0300
Message-ID: <20261219023133.45-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

netfs_perform_write() faults in the source iov before grabbing the
destination folio, then copies with copy_folio_from_iter_atomic().  The
faulted-in pages are not pinned and can be reclaimed again between the
fault-in and the atomic copy, for example while waiting for the folio or
under memory pressure.  If that happens, the atomic copy can return zero
and netfs_perform_write() returns -EFAULT when no bytes were written in
the syscall, even though the source buffer is valid; retrying the write
with the same buffer succeeds.

This was reported for CIFS buffered writes under memory-cgroup pressure,
where the write fails with -EFAULT after several GiB while the mapped
source buffer remains readable afterwards.  The bug was introduced when
netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
path since then, while CIFS only began routing buffered writes through it
in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
the regression appeared.  On the unpatched kernel the same race can also
end the syscall as a short write.  The failure is reproducible on 9p with
concurrent reclaim of the source pages: write() returns -EFAULT and a
retry of the same buffer succeeds, so the same mechanism can explain the
reported CIFS regression.

Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
drop the folio, reduce the chunk size if allowed, fault the source pages
back in on the next iteration and retry the loop.  Only return -EFAULT
if the source pages cannot be faulted in.

At the minimum chunk size, retries continue until the source pages stay
resident or the task is interrupted.  Each retry passes through
balance_dirty_pages_ratelimited_flags(); when that does not return an
error, cond_resched() allows the task to reschedule.  Signals are checked
after acquiring the folio.  A genuinely unreadable source still returns
-EFAULT at the loop-top prefault when no bytes were written, and partial
progress is returned as a short write.  On the same base kernel with this
patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
the invalid-buffer, resident-buffer, fsync and readback controls passing.

Reported-by: Roman Rus <rus.roman@gmail.com>
Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---

Roman, could you please test this patch against your original CIFS
reproducer? I reproduced the same failure mode on 9p, but have not yet
confirmed the fix with your CIFS workload.

 fs/netfs/buffered_write.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
index 42ca521fcad3..cab03444b9d5 100644
--- a/fs/netfs/buffered_write.c
+++ b/fs/netfs/buffered_write.c
@@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 			break;
 
 		cond_resched();
+		continue;
+
+copy_failed:
+		/*
+		 * The source pages can be reclaimed after the fault-in above,
+		 * e.g. under memory pressure, in which case the atomic copy
+		 * above can return zero.  Drop the folio, fault the source back
+		 * in on the next iteration and retry instead of returning
+		 * -EFAULT.
+		 */
+		folio_unlock(folio);
+		if (max_chunk > PAGE_SIZE)
+			max_chunk /= 2;
+		goto retry;
 	} while (iov_iter_count(iter));
 
 out:
@@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 	_leave(" = %zd [%zd]", written, ret);
 	return written ? written : ret;
 
-copy_failed:
-	ret = -EFAULT;
 error_folio_unlock:
 	folio_unlock(folio);
 	folio_put(folio);
-- 
2.43.0

