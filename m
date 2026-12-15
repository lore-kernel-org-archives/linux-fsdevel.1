Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332445;
	b=Y514zxh3ptYeTfT4LCo6eGzsxYphtP7VaXQPXE0joH/ee2nyISo9aLzwTyl9blO2ukZI
	 aU0Euwt5TeJnGza3TL6jfGaMdv5xgkxtGzYJG+ykL2/orCyOpafAi2xrnbiXQ+RWMH+Vl
	 YUsx+LXEQQo0nDqQOqXE7BUr75tE0n6KrIPWgmG5x0OshycLsmFIvSS0gC3ZCHnVqG5m4
	 BwvpZwDlQ+ZT1DTd82oNLY77JPMMlL4N4HeLrdfpbAX7wOSpbSHxtzzcLb37OjCGY7YW/
	 tZ8s+1n48FDahp7O/gnvV5SA6Jis5WuwzaLKZzi5eVJMKHPNsRp74ZPP7An89dS8Kdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=1Xl1MRNs3k9eCqD7ik5ff5AcLfX/Kel3gPBRDL3XNBg=;
	b=J2tWRVDFQKuA1GcHS8/2z+sPLieyiar94+vddXjAWgP2Kc6V1KBcdMPkvMKR/zSuF+x/
	 hMZT1sVSBdy+cXrzLoz+9wayufXPuqe0/VpgPPwo0sh1VBjs0KPuCfeyEYjRumxzr9oUf
	 OrQ83C2YgM3PtSFQ3HJhIdGggi4byzX6Yyx079Eb4KIiRSdGc0IYuiQDqsydSgzZ2MGyy
	 WwT5ifEw7fZ8/AdjdwB3yMOTf25qdd55N1HSw9HJu67i/U9vwrLTsvt5hg+H8hlL0Itzk
	 P/YeWmPu800jOG7PYhQn0+/JcFhwQ7jGJa8PaZipYg388PGs5uquhu/biBHeFjahhsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=chPTjjdF;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8925F606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 11:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8925F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=chPTjjdF
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jpYxQ1VVYz5B10R;
	Tue, 15 Dec 2026 19:00:42 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797332442;
	bh=y7x2xBi/KLvSk634Hsj/QH4Gx5pElp10sfF0F7BS2GY=;
	h=Date:From:To:Cc:Subject;
	b=chPTjjdF1ySVXn+7M9Pv7VOL9ieK3Htkx2BFaiWWRtVB/ByxSXD0qd5E1IZHdVgM5
	 Y9n7VoqnrTISo/0AxpGKFlafx3xnDlk6wIinxBw61sFEFGwWhZR0roPDvdGca/lXt1
	 /b8jDpUbVIOog0Dc/Z60+bxP8nY2oPPlSrsBuPMZyOwgl4ZzODCEB/9OXsvJ81kkGr
	 yQEDnarmp/spmc9PW3EWiIBvZV43qmCxUXoy1cvMnJjtKA5czQC57qBI6yawF6uwcE
	 1i1O7hKE8g11qJ/O8X1SQXjb9VH5Yi97Bo2SNVvbbhhTgTh8oUCVTuMIIoxX1f2ILC
	 kBbW4do5FFTJw==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6BFB0RnE004378;
	Tue, 15 Dec 2026 19:00:27 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 15 Dec 2026 19:00:30 +0800 (CST)
X-Zmail-TransId: 2afb6b211dcea67-fb5ac
X-Mailer: Zmail v1.0
Message-ID: <20261215190030095hdy0BVLXaOyQxAJctyowT@zte.com.cn>
Date: Tue, 15 Dec 2026 19:00:30 +0800 (CST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <linux-fsdevel@vger.kernel.org>
Cc: <viro@zeniv.linux.org.uk>, <brauner@kernel.org>
Subject: =?UTF-8?B?W1JGQ10gbW91bnQ6IGJpbmQgb3ZlciBhIGNvdmVyZWQgbW91bnRwb2ludCBpbiBhIHNoYXJlZCB0cmVl?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BFB0RnE004378
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 15 Dec 2026 19:00:42 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B211DDA.000/4jpYxQ1VVYz5B10R

Hi,

I would like maintainer feedback on a mount-propagation behaviour that is
easy to reproduce and currently only bounded by fs.mount-max.  I am not
posting a fix because the first question is whether this is intended
dentry-anchored semantics or whether propagation should be anchored to the
original user-visible mountpoint.

Problem
-------

When "/" is shared, repeatedly bind-mounting the same source onto the same
target path does not produce a linear stack.  From the second bind onward a
copy also appears at the source directory in peer "/", and every new mount
joins the same peer group, so each bind doubles the mounts:

  round 1: target=1 /root=0
  round 2: target=2 /root=1
  round 3: target=4 /root=3
  round 4: target=8 /root=7

A two-command minimal case:

  # mkdir -p /opt/s
  # mount --bind /etc /opt/s
  # mount --bind /var /opt/s
  # grep ' /etc ' /proc/self/mounts
  <one entry for /etc now exists>

Full loop for a private namespace:

  unshare -m bash -c '
    set -e
    mount --make-rprivate /
    mount --make-rshared /
    mkdir -p /opt/repro
    for i in 1 2 3 4; do
      mount --bind /root /opt/repro
      printf "round %d: target=%s /root=%s\n" "$i" \
        "$(awk "\$2==\"/opt/repro\"" /proc/self/mounts | wc -l)" \
        "$(awk "\$2==\"/root\"" /proc/self/mounts | wc -l)"
    done
  '

On 5.10.134, round 16 left 65,591 mounts and round 17 failed with ENOSPC
against fs.mount-max (100,000).  Ordinary single mounts still work below
the limit; the propagating bind is what fails.

Why
---

1. clone_mnt() copies the source's mnt_group_id unless CL_PRIVATE/CL_SLAVE/
   CL_SHARED_TO_SLAVE is set, so a bind of /root onto /opt/repro joins the
   peer group of shared "/".
2. On the second bind, /opt/repro resolves to the covering mount.
   lock_mount() uses that mount's root dentry (/root) as the mountpoint,
   which is needed so the stacked mount keeps visible path /opt/repro.
3. attach_recursive_mnt() passes the same mountpoint to propagate_mnt().
   propagate_one() accepts any peer for which is_subdir(dest_mp->m_dentry,
   peer->mnt.mnt_root) is true.  In peer "/", the /root dentry is visible
   at /root, so a copy is attached there and joins the same peer group;
   the next bind therefore doubles again.

This follows from two documented rules: a bind clone of a shared mount joins
the source peer group, and propagation is anchored to a dentry whose visible
path can differ between peers.  It is not a memory-safety bug.  The same
code path is present in next-20261204 by static inspection (where_to_mount(),
need_secondary(), mnt_set_mountpoint()); I did not test that tree.

History
-------

This resembles CVE-2016-6213 (d29216842a85, "mnt: Add a per mount namespace
limit on the number of mounts"), where the same repeated-bind loop produced
2^N mounts.  That commit added fs.mount-max rather than changing propagation
semantics.  A June 2026 linux-fsdevel report also described the peer-ring
growth for bind-onto-itself.

Questions
---------

1. Is the stray mount at the peer-visible source path (/root, /etc above)
   intended, and should propagation stay dentry-anchored when peer
   mnt_root values differ?
2. If intended, should we document the constraint and recommend
   --make-private or --make-rslave for repeated/scripted binds?
3. If not, acceptable directions might be: (a) keep the covering mount root
   as attach anchor but use the original visible mountpoint for propagation,
   re-resolving it per peer across stacked mounts and slaves; or (b) skip or
   privatise propagation when the propagation mountpoint is the destination
   mount's root rather than the user-supplied path.  Both need semantic
   decisions and regression testing (repeated binds, stacked mounts, slaves).

Scope
-----

Reachable with CAP_SYS_ADMIN, or by an unprivileged user in their own mount
namespace; effects stay within that namespace.  This is not a privilege
boundary issue, and fs.mount-max bounds amplification with ENOSPC rather
than a crash.

Thanks for guidance on whether this is by-design and whether a documentation
clarification or an RFC patch is preferred.
