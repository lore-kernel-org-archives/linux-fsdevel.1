Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535210;
	b=hHvPCGdykW9ROVRyrr9NNSrkkTub2zAyMVs5G+U2U/h5qeJ6UK56pqYWRMqoSDbqYyy9
	 yYYju1NWXlAGB/Sgyy3I3Bo8h1vtIk5ma97Z37FmCHWrMwM9ZuL0MFMj9NENjeb7Ljg9B
	 MnKN2tn2jXVQ4A0KFHTIEMBJ0QZH2YeZTMpUoKWGByS3GhXIt2fj+hD4c/UDzkeu1hO19
	 2HI8h8V6QeUtgdIdvy4pL9sD2LL7W/UAvK8jMKB/uZHaISSGt4rmh9laweK/E8gYEjNq2
	 YZiKyWmF0QxSqH3eG5AB/9FCTbzp77bCI2zAM1b99neVSAhf0Q0wKwBdsNfwILxU8bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535210;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nm6kkuGJorgsQrjCbru69xBSpVGbu/692uIinT2+FQk=;
	b=vuiEHadVRRESV5Bt2PrRnYmaPe41OBhcKkG3EcaIm6pji0bbAKq2woPCfrYF1MSnN0wR
	 ElVC8alSNgq/D9FD4SgsFSPH4qNTSbr/ZnYfMzihVj2kvuFIRm2DxlDy5PlWNMS70Lwb7
	 6NWzJn7/357s928M+MJpApTlYSkAp47kNppzRkGJy7QwJfFozvX+HQb12OdI/f8wPqRhT
	 ChBiCEBdG3B+keF3ibOrNQo/SjYyxLe5jsq8Wg/p2TVR7SumbNLTffAcXk+Le8S8uppzT
	 Wr3QrvAt9u80FAhCx6o6f4rLFTgCYi/2gvEdaqKKFzKZlR/YQ9qcYD9q5/XRixH4Rvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RPLG1Cqp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6824E606A33D;
	Thu, 17 Dec 2026 19:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=RPLG1Cqp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4A841F000D9;
	Thu, 17 Dec 2026 19:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797535210;
	bh=Nm6kkuGJorgsQrjCbru69xBSpVGbu/692uIinT2+FQk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RPLG1CqpnZvx+Ff1pR3JUGDh8tHbkgPXj0HiTRdDHNtDyg8vQSWAC9JWe5YXhBY9l
	 tT79Bn9EFXT6vq7YnsSQCvNTfi6kFrOh/P+OEbhf9Nl8bzWBEzase5CM/Xl3DnC6j2
	 pcPFfQwrMoUsqJQuOBX7JzWxZoM0QCDqiO537n3c=
Date: Thu, 17 Dec 2026 11:20:09 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qian Xiao <heyheyco@gmail.com>
Cc: Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Krystian Kaniewski
 <krystianmkaniewski@gmail.com>
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in
 xas_find_marked()
Message-Id: <20261217112009.145e83b7afae607c5fd862e7@linux-foundation.org>
In-Reply-To: <20261217181132.2249852-1-heyheyco@gmail.com>
References: <20261124213424.2224554-1-heyheyco@gmail.com>
	<20261126190847.3064508-1-heyheyco@gmail.com>
	<20261127222110.3755894-1-heyheyco@gmail.com>
	<20261128191203.6d8a42b8a55809048367f903@linux-foundation.org>
	<20261129235255.848478-1-heyheyco@gmail.com>
	<20261202170644.8b79f3de9e4e9c1df1b85e0f@linux-foundation.org>
	<20261217181132.2249852-1-heyheyco@gmail.com>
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

On Thu, 17 Dec 2026 10:11:31 -0800 Qian Xiao <heyheyco@gmail.com> wrote:

> On Wed, 2 Dec 2026 17:06:44 -0800 Andrew Morton wrote:
> > I've temporarily turned your patch into a series of three:
> >
> > 1: add the test
> > 2: add your fix
> > 3: add a (needed) -fix for the Sashiko thing
> 
> I noticed the xas_find_marked() series is no longer in mm-unstable. Is
> it on hold, and would you like me to look into the races flagged in the
> follow-up review?

Yeah, sorry.  I split the testcase apart from the fix to make the
effects of the fix demonstrable in testing.  Then I was poking at the
(legitimate) Sashiko report.  Then I ran out of time and shelved it for
later.  It's very low-priority as far as I can tell - no in-tree
callers are affected by this bug.

I'll append the resulting 2-patch series here.  Please take a look at
progressing this when you have time.

The xarray.c change is very large for something which nobody presently
cares about!  So top priority should be getting this change down to a
more appropriate size.

Thanks.





From: Qian Xiao <heyheyco@gmail.com>
Subject: lib/test_xarray: check marked iteration across multi-index entries
Date: Fri, 27 Nov 2026 14:21:09 -0800

Patch series "xarray: fix marked iterator index after multi-index
entries", v2.

A marked XArray lookup can move its index backwards when the search starts
in a multi-index entry.  A later search can use an offset that no longer
agrees with the index and return an entry already passed.

Patch 1 adds Qian Xiao's tests for lookup, splitting, pausing and
advancing across marked multi-index entries.  Patch 2 adds a userspace
test which splits an entry in the middle of an xas_find_marked() call.
Patch 3 is Qian's iterator fix.  It also stops a concurrent sibling store
from sending an advancing search backwards, and it retries if the entry
was split during the lookup.


This patch (of 2):

Add Qian's test cases first. They check the index and returned entry
when a lookup starts inside a marked multi-index entry, after that
entry is split, and when the walk is paused or continued. They expose
the existing index and offset mismatch before the iterator changes.

Link: https://patch.msgid.link/20261127222110.3755894-1-heyheyco@gmail.com
Signed-off-by: Qian Xiao <heyheyco@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox <willy@infradead.org>

 lib/test_xarray.c |  165 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 165 insertions(+)

--- a/lib/test_xarray.c~lib-test_xarray-check-marked-iteration-across-multi-index-entries
+++ a/lib/test_xarray.c
@@ -1348,6 +1348,170 @@ out:
 #endif
 }
 
+static noinline void check_multi_find_marked_nonleaf(struct xarray *xa)
+{
+#ifdef CONFIG_XARRAY_MULTI
+	unsigned int order = XA_CHUNK_SHIFT + 1;
+	unsigned long next = 1UL << order;
+	unsigned long start = next - 1;
+	XA_STATE(xas, xa, start);
+	XA_STATE_ORDER(split, xa, 0, 0);
+	void *entry;
+	unsigned long i;
+
+	/* Multi-index entry in two slots of a non-leaf node, both marked. */
+	xa_store_order(xa, 0, order, xa_mk_index(0), GFP_KERNEL);
+	xa_set_mark(xa, 0, XA_MARK_0);
+	XA_BUG_ON(xa, xa_store_index(xa, next, GFP_KERNEL) != NULL);
+	xa_set_mark(xa, next, XA_MARK_0);
+
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(0));
+	XA_BUG_ON(xa, xas.xa_index != start);
+
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(next));
+	XA_BUG_ON(xa, xas.xa_index != next);
+
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != NULL);
+	rcu_read_unlock();
+
+	xa_destroy(xa);
+	XA_BUG_ON(xa, !xa_empty(xa));
+
+	/* Split the multi-index entry after a lookup begins inside it. */
+	xa_store_order(xa, 0, order, xa_mk_index(0), GFP_KERNEL);
+	xa_set_mark(xa, 0, XA_MARK_0);
+	XA_BUG_ON(xa, xa_store_index(xa, next, GFP_KERNEL) != NULL);
+	xa_set_mark(xa, next, XA_MARK_0);
+
+	xas_set(&xas, start);
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(0));
+	XA_BUG_ON(xa, xas.xa_index != start);
+	rcu_read_unlock();
+
+	xas_split_alloc(&split, xa_mk_index(0), order, GFP_KERNEL);
+	if (xas_error(&split)) {
+		XA_BUG_ON(xa, true);
+		goto out;
+	}
+	xas_lock(&split);
+	xas_split(&split, xa_mk_index(0), order);
+	for (i = 0; i < next; i++)
+		__xa_store(xa, i, xa_mk_index(i), 0);
+	xas_unlock(&split);
+
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(next));
+	XA_BUG_ON(xa, xas.xa_index != next);
+
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != NULL);
+	rcu_read_unlock();
+
+	xa_destroy(xa);
+
+	/* Nothing marked past the index already walked. */
+	xa_store_order(xa, 0, order, xa_mk_index(0), GFP_KERNEL);
+	xa_set_mark(xa, 0, XA_MARK_0);
+	XA_BUG_ON(xa, xa_store_index(xa, next, GFP_KERNEL) != NULL);
+
+	xas_set(&xas, start);
+	rcu_read_lock();
+	entry = xas_load(&xas);
+	XA_BUG_ON(xa, entry != xa_mk_index(0));
+	XA_BUG_ON(xa, xas.xa_index != start);
+	rcu_read_unlock();
+
+	xas_set(&split, 0);
+	xas_split_alloc(&split, xa_mk_index(0), order, GFP_KERNEL);
+	if (xas_error(&split)) {
+		XA_BUG_ON(xa, true);
+		goto out;
+	}
+	xas_lock(&split);
+	xas_split(&split, xa_mk_index(0), order);
+	for (i = 0; i < next; i++)
+		__xa_store(xa, i, xa_mk_index(i), 0);
+	xas_unlock(&split);
+
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != NULL);
+	rcu_read_unlock();
+
+	xa_destroy(xa);
+
+	/* Pausing resumes at the next marked entry, without repeating. */
+	xa_store_order(xa, 0, order, xa_mk_index(0), GFP_KERNEL);
+	xa_set_mark(xa, 0, XA_MARK_0);
+	XA_BUG_ON(xa, xa_store_index(xa, next, GFP_KERNEL) != NULL);
+	xa_set_mark(xa, next, XA_MARK_0);
+	xas_set(&xas, start);
+	rcu_read_lock();
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(0));
+	XA_BUG_ON(xa, xas.xa_index != start);
+	xas_pause(&xas);
+	XA_BUG_ON(xa, xas.xa_index != next);
+	entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+	XA_BUG_ON(xa, entry != xa_mk_index(next));
+	XA_BUG_ON(xa, xas.xa_index != next);
+	rcu_read_unlock();
+
+	xa_destroy(xa);
+
+	/*
+	 * A leaf multi-index entry.  The next step must not use a canonical
+	 * slot left behind by the first lookup.
+	 */
+	if (XA_CHUNK_SHIFT > 2) {
+		unsigned int leaf_order = 2;
+		unsigned long leaf_next = 1UL << leaf_order;
+		unsigned long leaf_start = leaf_next - 1;
+
+		xa_store_order(xa, 0, leaf_order, xa_mk_index(0), GFP_KERNEL);
+		xa_set_mark(xa, 0, XA_MARK_0);
+		XA_BUG_ON(xa, xa_store_index(xa, leaf_next, GFP_KERNEL) != NULL);
+		xa_set_mark(xa, leaf_next, XA_MARK_0);
+
+		xas_set(&xas, leaf_start);
+		rcu_read_lock();
+		entry = xas_find_marked(&xas, ULONG_MAX, XA_MARK_0);
+		XA_BUG_ON(xa, entry != xa_mk_index(0));
+		XA_BUG_ON(xa, xas.xa_index != leaf_start);
+		rcu_read_unlock();
+
+		xas_set(&split, 0);
+		xas_split_alloc(&split, xa_mk_index(0), leaf_order, GFP_KERNEL);
+		if (xas_error(&split)) {
+			XA_BUG_ON(xa, true);
+			goto out;
+		}
+		xas_lock(&split);
+		xas_split(&split, xa_mk_index(0), leaf_order);
+		for (i = 0; i < leaf_next; i++)
+			__xa_store(xa, i, xa_mk_index(i), 0);
+		xas_unlock(&split);
+
+		rcu_read_lock();
+		entry = xas_next_marked(&xas, ULONG_MAX, XA_MARK_0);
+		XA_BUG_ON(xa, entry != xa_mk_index(leaf_next));
+		XA_BUG_ON(xa, xas.xa_index != leaf_next);
+		rcu_read_unlock();
+	}
+
+out:
+	xa_destroy(xa);
+	XA_BUG_ON(xa, !xa_empty(xa));
+#endif
+}
+
 static noinline void check_find_1(struct xarray *xa)
 {
 	unsigned long i, j, k;
@@ -1472,6 +1636,7 @@ static noinline void check_find(struct x
 	check_multi_find_2(xa);
 	check_multi_find_3(xa);
 	check_multi_find_4(xa);
+	check_multi_find_marked_nonleaf(xa);
 }
 
 /* See find_swap_entry() in mm/shmem.c */
_


From: Qian Xiao <heyheyco@gmail.com>
Subject: xarray: fix index jumping backwards in xas_find_marked()
Date: Fri, 27 Nov 2026 14:21:09 -0800

A page-cache scan starting inside a marked large folio can move its
index backwards. If that folio is split during the scan,
filemap_get_folios_tag() can return newly split folios before the
requested range. Background writeback can spend its finite page
budget on those folios and leave dirty folios in the requested range
for a later pass. This can increase dirty-page throttling for writers.
Folios under writeback cannot be split, and this review has not found
a case where a data-integrity sync reports success without writing
the requested dirty data.

xas_find_marked() can move xa_index backwards to the first slot of
a multi-index entry. After the cursor is walked, xa_offset can
also disagree with xa_index. If that entry is split, the next search
can return a marked entry below the index already reached.

Keep xa_index while resolving a sibling. Align xa_offset before
advancing or pausing, and make xas_next_marked() use the slower path
when the two disagree. Return XA_RETRY_ENTRY if a changed tree would
move the index backwards or descend into the wrong node. Have
xa_find_after() handle the retry before its sibling check.

A marked slot which the search has selected can be replaced with a sibling
entry by a concurrent multi-index store.  Keep advancing in that case.
Going back to the entry's first slot would leave xa_offset behind xa_index
and could return an entry already passed, which xa_find_after() could then
mistake for a sibling of its starting entry and skip.

An entry can also be split under RCU after xas_find_marked() has read the
sibling entry in xa_index's slot and before it reads the entry's first
slot.  The first slot then holds the first of the new, smaller entries.
That would be returned although xa_index is in one of the others, and the
next call would skip the entry which is now at xa_index.  Read xa_index's
slot again before returning, and return XA_RETRY_ENTRY if it no longer
points to xa_offset.  This needs an smp_rmb(): xas_split() and
xas_try_split() write xa_index's slot before they write the first slot,
and we read them in the other order.  No in-tree user is known to be
affected by this one.  The page cache checks each folio with xas_reload()
after taking a reference, and the other callers either hold the xa_lock or
have no multi-index entries.

xas_load() and xas_find() have the same problem with a split, in
xas_descend().  That is not fixed here.

[akpm@linux-foundation.org: keep advancing after a concurrent sibling store]
[akpm@linux-foundation.org: retry if the entry was split during the lookup]
Link: https://lore.kernel.org/b0bf98a720f546f69ae25ce7a9ebf702.3@linux-foundation.org
Link: https://patch.msgid.link/20261127222110.3755894-1-heyheyco@gmail.com
Fixes: b803b42823d0 ("xarray: Add XArray iterators")
Signed-off-by: Qian Xiao <heyheyco@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/sashiko-outbox-239089@kernel.org
Closes: https://lore.kernel.org/sashiko-outbox-248890@kernel.org
Cc: Matthew Wilcox <willy@infradead.org>
Cc: <stable@vger.kernel.org>

 include/linux/xarray.h |    3 +
 lib/xarray.c           |   64 ++++++++++++++++++++++++++++++++++-----
 2 files changed, 59 insertions(+), 8 deletions(-)

--- a/include/linux/xarray.h~xarray-fix-index-jumping-backwards-in-xas_find_marked
+++ a/include/linux/xarray.h
@@ -1778,7 +1778,8 @@ static inline void *xas_next_marked(stru
 	void *entry;
 	unsigned int offset;
 
-	if (unlikely(xas_not_node(node) || node->shift))
+	if (unlikely(xas_not_node(node) || node->shift ||
+			xas->xa_offset != (xas->xa_index & XA_CHUNK_MASK)))
 		return xas_find_marked(xas, max, mark);
 	offset = xas_find_chunk(xas, true, mark);
 	xas->xa_offset = offset;
--- a/lib/xarray.c~xarray-fix-index-jumping-backwards-in-xas_find_marked
+++ a/lib/xarray.c
@@ -11,6 +11,7 @@
 #include <linux/list.h>
 #include <linux/slab.h>
 #include <linux/xarray.h>
+#include <asm/barrier.h>
 
 #include "radix-tree.h"
 
@@ -1288,6 +1289,9 @@ void xas_pause(struct xa_state *xas)
 	if (xas_invalid(xas))
 		return;
 
+	if (node && xas->xa_offset != get_offset(xas->xa_index, node))
+		xas->xa_offset = get_offset(xas->xa_index, node);
+
 	xas->xa_node = XAS_RESTART;
 	if (node) {
 		unsigned long offset = xas->xa_offset;
@@ -1450,6 +1454,36 @@ void *xas_find(struct xa_state *xas, uns
 EXPORT_SYMBOL_GPL(xas_find);
 
 /**
+ * xas_was_split() - Was the entry split while xas_find_marked() looked it up?
+ * @xas: XArray operation state.
+ *
+ * If xa_index is inside a multi-index entry, xas_find_marked() reads the
+ * sibling entry in xa_index's slot, sets xa_offset to the slot which that
+ * points to and reads the entry from there.  Under RCU the entry can be
+ * split between those two reads, and the slot at xa_offset then holds an
+ * entry which no longer includes xa_index.
+ *
+ * So read xa_index's slot again.  xas_split() writes that slot before it
+ * writes the slot at xa_offset and we read them in the other order.  If we
+ * read a new entry at xa_offset then we will see that xa_index's slot has
+ * changed too.
+ *
+ * Return: %true if xa_index's slot no longer points to xa_offset.
+ */
+static bool xas_was_split(const struct xa_state *xas)
+{
+	unsigned int offset = get_offset(xas->xa_index, xas->xa_node);
+
+	if (xas->xa_offset == offset)
+		return false;
+
+	/* Pairs with rcu_assign_pointer() in xas_split() */
+	smp_rmb();
+	return xa_entry(xas->xa, xas->xa_node, offset) !=
+			xa_mk_sibling(xas->xa_offset);
+}
+
+/**
  * xas_find_marked() - Find the next marked entry in the XArray.
  * @xas: XArray operation state.
  * @max: Highest index to return.
@@ -1500,6 +1534,14 @@ void *xas_find_marked(struct xa_state *x
 		xas->xa_offset = xas->xa_index >> xas->xa_node->shift;
 	}
 
+	if (advance &&
+	    xas->xa_offset != get_offset(xas->xa_index, xas->xa_node)) {
+		if (!xas->xa_node->shift)
+			xas->xa_offset = ((xas->xa_index - 1) & XA_CHUNK_MASK) + 1;
+		else
+			xas->xa_offset = get_offset(xas->xa_index, xas->xa_node);
+	}
+
 	while (xas->xa_index <= max) {
 		if (unlikely(xas->xa_offset == XA_CHUNK_SIZE)) {
 			xas->xa_offset = xas->xa_node->offset + 1;
@@ -1512,14 +1554,14 @@ void *xas_find_marked(struct xa_state *x
 
 		if (!advance) {
 			entry = xa_entry(xas->xa, xas->xa_node, xas->xa_offset);
-			if (xa_is_sibling(entry)) {
+			if (xa_is_sibling(entry))
 				xas->xa_offset = xa_to_sibling(entry);
-				xas_move_index(xas, xas->xa_offset);
-			}
 		}
 
 		offset = xas_find_chunk(xas, advance, mark);
 		if (offset > xas->xa_offset) {
+			if (offset <= get_offset(xas->xa_index, xas->xa_node))
+				return XA_RETRY_ENTRY;
 			advance = false;
 			xas_move_index(xas, offset);
 			/* Mind the wrap */
@@ -1533,10 +1575,17 @@ void *xas_find_marked(struct xa_state *x
 		entry = xa_entry(xas->xa, xas->xa_node, xas->xa_offset);
 		if (!entry && !(xa_track_free(xas->xa) && mark == XA_FREE_MARK))
 			continue;
-		if (xa_is_sibling(entry))
+		if (xa_is_sibling(entry)) {
+			advance = true;
 			continue;
-		if (!xa_is_node(entry))
+		}
+		if (!xa_is_node(entry)) {
+			if (xas_was_split(xas))
+				return XA_RETRY_ENTRY;
 			return entry;
+		}
+		if (xas->xa_offset != get_offset(xas->xa_index, xas->xa_node))
+			return XA_RETRY_ENTRY;
 		xas->xa_node = xa_to_node(entry);
 		xas_set_offset(xas);
 	}
@@ -2263,12 +2312,13 @@ void *xa_find_after(struct xarray *xa, u
 		else
 			entry = xas_find(&xas, max);
 
+		if (xas_retry(&xas, entry))
+			continue;
 		if (xas_invalid(&xas))
 			break;
 		if (xas_sibling(&xas))
 			continue;
-		if (!xas_retry(&xas, entry))
-			break;
+		break;
 	}
 	rcu_read_unlock();
 
_

