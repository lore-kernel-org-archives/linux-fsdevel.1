Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243280;
	b=2jt4qFHRA2mWfQJyp9pqvacnx3gXC130ewXj/Q2n2y2JGOp4vkG154cCWErWKyuhpEuA
	 T92YflX74ZeBQY2b7pGA6+ejJajfsFemrIdPV6J0Ut6EuwmEBUWREgnmkYUEZfeLd5QtE
	 P3QXkpAmr6DsC5J/WvK7DTsjpwKMjKcZNDWtCeidJpmVQXyDCEUM8eQ14PUQIkCQ82l+/
	 /Xkid9ZC3z+eo9lQ1AdxUKFUNJVbKpWcl60HfVFk/+dC+LnPKRgzp/SBQFHhcl002dQzR
	 +8Kt3V4UwVcjQaB1bdyFwZgPlKhEW2hyPt00JBkJ7Q6XMrux5+RSROTSBaC7bdyFyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243280;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yNGIkaFZrWwM4LUv90k05hSflE9eZNT1d2Mt2e+MN0M=;
	b=mySlZ8IfJ95EGJW+OzUU74gS2PQu3WDydIcPGmPVWVmGAEQoiJMV+TT4gO5qpnUDoA5S
	 6f9PdjimQAizrCtKazmWgNerF6UoILofC3WF8yk9hGxcySK0ZX0Vi/hf3EsacqVPoz76k
	 btuxn6OZlarX8AQLtbNMSTo8xGBa2jsLdPjZv+3wkragqRuzE2tjSFPtvn44AdJdVaK0v
	 VkFB88UKWC8OGKLyczf43ovUJwNhACqCjfMIiYYLy6erl6qutkmY5Wi59zrMOymveb2Xq
	 fz3lmZMwbZ/kZQy0fNfEkG6sU8xBwkoA6vG6KrJeuAUmXEnjoTpewcK2TSd+U9UZuXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ms8t3sy8;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AED9606A327;
	Mon, 14 Dec 2026 10:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AED9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ms8t3sy8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797243277; bh=yNGIkaFZrWwM4LUv90k05hSflE9eZNT1d2Mt2e+MN0M=;
	h=From:To:Cc:Subject:Date;
	b=ms8t3sy8tRpsQCl1+EfDxPrq1rTc+dsYBgwroTlKNJyGdsEpew09QzOO22p+tAvOM
	 t/1FbMcABwpLTpMio06xVX/qmWrBbqGKj+D8+EVYzlH2DP4g5yXGSFAP/63eFPBsJx
	 jaIer/HDhYvXWwra4Zad92vSx81NMo8Mhw/ET6Ik=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 39D06AD4; Mon, 14 Dec 2026 18:14:29 +0800
X-QQ-mid: xmsmtpt1797243269tm2baizwl
Message-ID: <tencent_66672DB6A7D1EE57BA0D15B642CFF0456808@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ36INDcNSd9uH2l+K/mLoMXM2zy9b8M1DGn+1vs9TbPRvv4rdgv
	 6b1rUa7vajuACFpzCRIn+/urVCJvQJg0GsskZIKhrosAt8V3hE8E0/Q4exlM+MjW8xrOuupT/AqN
	 k3nI9QT5d7n+t3GrMD06ZpbkXecV2d/SFoGTzxjih6cSdfPfbyOA7DHtl2VeWRPERzSGWehiyScQ
	 xNHdo/joyNMp3+QXVb+8pWIOb0D9Q6O9r6964Wv6Yzcwjyv+SIwv84VGJpdhrVBVKEuHxvfRjX94
	 9THC+A2M+ut5E5CZt874Bx76KlQM8WQdEx9KoFt7m9595zVn9GFQoYrgUi+/0YKTXs8SL4Zzzxdd
	 6LGUKfbzEy1TpGxh+KDbbT8QY7Q9iVjAUbk5GxwTF6B/l2IgQVUmGgrN1+3zVnHpCwLBw0cLHgjM
	 42OMRIcjO+em4x5mrvg+h9rlRM82nqCWiXNo9ufepyJMHsI2hr3+MY6A6StlHi8GwpyFFm6sWY+r
	 +hhDtJG+g7iUqmvmdneRdfh0XXtDmWQeAEvgmjpNje5DxdoUAqTwZEchwo7KsV3auk+zUpZVTG60
	 GR2IFo+1C0Nvier+sFw58a72wU/nC7jKmkCjknQasAnxsaiHrXmSEAXau/Es+rcynrmldbjT0xaz
	 JgJuWqdXI20BHhSaCEqODgZTPNg9wDZqD4hID4MsGz048rN90H1eLajuInplLpBAy5/bgbhEzd9U
	 to4vKWMJuAoKswSMNnWj6wS/1j6t3QT3gAVpB4PyNvLv/JrdFzAa8IB69O6XwG1sasqTXw3tSgLI
	 1GKYdmlf+HO6q9KIFwvtF7wHnF1kTaN39X4Vepr2RI256rSan1DJWcH0Jjf5ttdJUjfEKRWZY1FG
	 HaMouUjy4KJCh/JG+AKdEDP7U8xcsPzpYqgJkXZtfBtcOAy5IcXMTu4PEUG1oC4wVqKq2jjk+oHc
	 d+xA9GbhLMueQ+W0fa9+BlhNnAbvHnsyMUqy5EXm37LJ1H7iBpT2NHIDKSMiaEcg41CoIC4BwH/S
	 KKOciXKCJjFlR381EWvW2bpZYSWdAN7gRMVazRPxsHMe9aW6+4g7wijOHbrPY/WoG1s9fL7APvRV
	 ibRent
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jingyi Sun <1045704958@qq.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] mm/page-writeback: avoid 32-bit overflow in node_dirty_limit()
Date: Mon, 14 Dec 2026 18:14:26 +0800
X-OQ-MSGID: <20261214101426.109344-1-1045704958@qq.com>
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

In node_dirty_limit(), when vm_dirty_bytes is set, the expression
DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE) * node_memory /
global_dirtyable_memory() multiplies two page counts in unsigned long
arithmetic before dividing.

On 32-bit systems (including single-node UMA machines, since
node_dirty_ok() is called from get_page_from_freelist()), even modest
configurations overflow 32-bit unsigned long. For example, with
200,000 dirtyable pages (~800 MiB) and vm.dirty_bytes = 100 MiB
(25,600 pages), 25,600 * 200,000 wraps modulo 2^32 and yields 4,125
pages (~16 MiB) instead of 25,600 pages (and can collapse to 0 when
the product is near a multiple of 2^32).

Use mul_u64_u64_div_u64() to avoid intermediate multiplication
overflow on both 32-bit and 64-bit architectures.

Fixes: a756cf590853 ("mm: try to distribute dirty pages fairly across zones")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 mm/page-writeback.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 0694ec4098f6..e2ee17f18f81 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -441,8 +441,8 @@ static unsigned long node_dirty_limit(struct pglist_data *pgdat)
 	unsigned long dirty;
 
 	if (vm_dirty_bytes)
-		dirty = DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE) *
-			node_memory / global_dirtyable_memory();
+		dirty = mul_u64_u64_div_u64(DIV_ROUND_UP(vm_dirty_bytes, PAGE_SIZE),
+					    node_memory, global_dirtyable_memory());
 	else
 		dirty = vm_dirty_ratio * node_memory / 100;
 
-- 
2.43.0

