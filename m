Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138243;
	b=Fqh/mlHU7MWA28fE+ipCmXVyHKLCTD+DTu/RL4KjWRLniaGmZx2CcSFBg6ORoBU9AOWZ
	 qknD+BLkSCutCbSZvsVQdXWlkbyZUbv0SA9x/UjoyJ20/TyEawNr3OMGZd4+aPYTK5Hw8
	 ptIcNBLzwBgoKjXG0cchSRoi7/ntVkbrJ0iQjgcv9c1UE91cAz813ACM2TQ872ri5gCS1
	 8an8qUSh3a/7PNrJMgY+16WiV8rT7I/pvmQN5mMXx850iT4g4YkOSyV0Dw1OXAnjxfCnJ
	 3qa0fcBkmo3BT9Wz8lsCswJyv5nCARYM8f1RCnKDDaFXFE0Js8jFJbyyUVjZwIYZRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ztB80cOTXBOCju6giGJXltVInRHpSg8l+hIoAnEqF/I=;
	b=hVsIZa3se3HFkUeMyYRHOn2GmrwDU8kKa0bIhbwnwiJ3963sNhARtagQayRkbEJDX4wv
	 o8/qYH7J8TylG87u+XGGG7BpnJwlaL63lNj4FOpBgRMJ6scfLOZ1D8YRfmiKovvuNdjrB
	 jDbDa3x57R51ruFirMcCwICy6goQavWRAGlFapnjJd1Y6Md66jxqocmha7cgkmGOEWY3x
	 hXtOsZL9SsHG0kKSQqQfglaoEOBgqdJvRsS1ab0AkptnTEgM8Vc5Uo3l+FSf1QkZPLcPs
	 TM/wlEHbZE8bnnddIZdDIGQS0w06/N1B5r4AYT65PqLOI5dSE665aoIxOWvdKXPRRyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=YPhKC+9T;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB17606A31F
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 18:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=YPhKC+9T
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso30567327b3.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 10:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1798138242; x=1798743042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztB80cOTXBOCju6giGJXltVInRHpSg8l+hIoAnEqF/I=;
        b=YPhKC+9T+IHB6k0KzXf+ceyZe1SP42aisuYak3LnYN4hcF0JntOiDcMAZ6RO2+Icb6
         FEl94hKWjarkOn8bB9vd4r6vmh4gKyuBXsyd7J3RLgJoXf//DUkfeLJv1Lez0GcWOc07
         b3/76fhu2w7/JGweWZKjy+wIxWY70z4NTo4PnDr3+ANuZLSGv30hGTgxc2B3P0OkJFl4
         LhA17JQnYGvQRSm7WrDJRIoAHNB3bdwPtklHhArJfY/LxgVe2l1Acwp6/lmg0Tp72HZy
         ObKcY18Ez/3DTClqWSo3rO3JwvvvAQaGFpsNjvTRizwNj7vjg4wtaWn58rvZXx37nF8N
         yPVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138242; x=1798743042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ztB80cOTXBOCju6giGJXltVInRHpSg8l+hIoAnEqF/I=;
        b=HengqY//3VtCLm9bAx59sWGoUkRnVESPeRzWqGn+GcRsDAMymheT0GT1JljP4RmU3y
         qg0yMpilEW/SvQwSog2sg3GaVIJKriIThILJKIHW3EepdYOilBU9QlD+KwJ5BaKdd5i6
         QUgG2q0jEjoXk5xAw6o4f+D9oJOCW8U+MuXEw7purQX7LeW9DbD/B/tIzeHXUzrD7ax7
         J3Y80yNCHXDmmPtdhfgT5kpIWw0iXHBLaDpKhc7k2u1ZCQwB/CnYa3U7+9b/oHbJrRxM
         5zdMDEWmceVQNUr0SfRirSJZF4NUZDexC3LqOJYduXC976SbVi+PmHIqtCpOVU3y17c0
         OXYQ==
X-Forwarded-Encrypted: i=1; AL+hErFt5oRu1q9hkIUwYJRxwMLxWDgPNp2ypxd/4PDfFF/Htus4OtKcpnf7sRD61nii7D0B4PYXqxQVHIGlZgz+@vger.kernel.org
X-Gm-Message-State: AB4q+uGvCuW/mlWoDxZOli80X4fcfQ+94x/G86zr/Iloj39Tf3QoZq2T
	9KpKjfDsDru9Dow2kfGelVvt+/S3ja7Klean59/WzwSG1I1kBXUgWuaHCCFqBFLEVQ==
X-Gm-Gg: AZFdTZcENA3yaO38doQVUmnaQaJt1EVwxza+w4NdIiHFmjGtaB0AJ9WXxltJ3Zp/e/h
	VB2RtTNdoO8geZfB9sDB84wq5z6MNN1ISIwjG4Hh+cn5B8yTOKwSSGj8iH0YsWFO/w6Vi8Y6dPO
	+ZF5VcZyAfBbs8pVGoXiHeAI2dgwPuyGiQZVC8042vWI9/Ki71NfFvmFCkAM5oOHSQvsEUOUF6d
	rzHGdvqKtd7+mA+xqkfB4aqu/ZYK4oPXVgHgjauyzYOQLLmCQRl0cXnNqczr8EmiHRR7FPOM1xa
	Uta7hpaRWDzQsXIrF9YxUQj4LLrbfxXZ5rQBHbeh9bGu+ZrjujY98v4d1oaSNZfVpdle0FIof0i
	od6eKc3qBzhxx96W6/nAJE9wTVDDxG74zujuOqX3DMO5ZYtoazRFxsHs4n7IzKWWuXPlTrU/Wjx
	JxjBt50qHai6TDdu3AW5lij7SpuL1fyJtU5CtSBRcWxRR2lCTRR0Jhgfi5Nh/yFfeLubY8MN43E
	j3xhnek3GPlB+/8R0LiN2kwSy41ej0lBGSjjXKSiWTaW+uiyxKna4yvHEmLqF1prsDuv9PhXiDI
	Lqcs8CNDXGRlFD66wm4dO0hb60gc1v2Ijy1gqA5zsOsaH0748ATk5Svg6zm4gPksXY82TxyyDg=
	=
X-Received: by 2002:a05:690c:c511:b0:8b9:c50:c72c with SMTP id 00721157ae682-8b91926e195mr43713317b3.24.1798138241878;
        Thu, 24 Dec 2026 10:50:41 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm79534377b3.24.2026.12.24.10.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:50:41 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] hfs: avoid reusing occupied CNIDs after deletion
Date: Thu, 24 Dec 2026 13:50:11 -0500
Message-ID: <20261224185011.773981-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224184921.772709-1-hengyul@cs.unc.edu>
References: <20261224184921.772709-1-hengyul@cs.unc.edu>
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

Hi Slava,

v4 is larger than v3 (394 new lines, v3 had 215). Here are the reasons
for the main changes, and the new code that we have not discussed yet.

1. Your questions from the last mail
------------------------------------

"this structure looks like good addition for struct hfs_find_data"
  I agree. My plan was a local array in hfs_btree_max_cnid(). Now
  struct hfs_find_data has the array levels[], with one struct
  hfs_btree_level for every level of the tree. This is why
  hfs_btree_max_cnid() and hfs_correct_next_unused_CNID() take fd now.

"Do we need to have height here?"
  Yes. It is the height that the node of this level must have.
  hfs_btree_max_cnid() compares it with node->height after it has read
  the node. If they are different, it returns HFS_INVALID_CNID.

"we are dropping value of all nodes in the tree. I am still not
completely sure that it's not overkill. Do I have valid concerns?"
  Yes, you are right, only one path is affected. In my last mail I said
  that we need hfs_btree_drop_max_cnid() when a node was freed and read
  again, because its node->parent is 0 then. With levels[] in struct
  hfs_find_data, as you suggested, this is not needed anymore.
  hfs_brec_find() saves the nodes of the path in fd->levels[], and
  hfs_brec_update_max_cnid() takes the parents from there and not from
  node->parent. So I removed hfs_btree_drop_max_cnid().

  Now an update sets HFS_INVALID_CNID only in nodes of this path. The
  two main cases are:
  - The largest CNID of the leaf node became smaller. max_cnid of a
    parent may come from the removed record. Then max_cnid of this
    parent is set to HFS_INVALID_CNID, and it is computed again when it
    is needed.
  - max_cnid of the leaf node cannot be computed. Then max_cnid of the
    leaf node and of its parents is set to HFS_INVALID_CNID, because
    the old values may be wrong. hfs_brec_update_max_cnid() returns the
    error.

"it sounds like we need to have an error checking here"
  Yes. A record with a wrong length is an error now, it is not cut
  with min_t() anymore.

The other remarks are done as we discussed. One thing is different:
hfs_brec_index_max_cnid() does not read the child node. It saves the ID
of the child node in fd->levels[], and the loop of hfs_btree_max_cnid()
reads this node. So there is no cnode / found_node variable.

2. New code, please check it first
----------------------------------

a), b) and c) are needed because the parents are taken from
fd->levels[] now. d) and e) are about the error that
hfs_brec_update_max_cnid() returns now.

a) hfs_brec_find() saves the path. It returns -EIO if the depth of the
   tree is 0 or larger than 16, because the array has 16 entries.
   Apple's code has the same limit (kMaxTreeDepth).

b) New function hfs_brec_first_leaf_path(). If the key of a new record
   is smaller than the first key of the tree, hfs_brec_find() stops at
   an index node, but hfs_brec_insert() adds the record to the first
   leaf node. So the saved path is not complete, and this function
   saves the path to the first leaf node.

   The function runs for every b-tree, but only the catalog tree uses
   the saved path. I have seen this case only in the extents tree. If
   you prefer, we can remove this function and return -EFSCORRUPTED
   when this happens in the catalog tree. That is about 45 lines less.

c) If a parent cannot be read, hfs_brec_update_max_cnid() still updates
   the nodes above it, because their max_cnid may be out of date. It
   returns the error at the end.

d) If hfs_brec_update_max_cnid() fails, hfs_brec_insert() finishes the
   change of the tree first and returns this error at the end. If it
   returned at once, a new node could be missing in the index after a
   split. The new record stays in the tree, although the caller gets an
   error.

e) If hfs_brec_update_max_cnid() fails, hfs_brec_remove() ignores this
   error. In my last mail I said that it returns the error too. I
   changed this after I read your review of "hfs: propagate errors from
   B-tree parent updates" [1]. The problem is the same here: the record
   is already removed. If hfs_brec_remove() returned an error,
   hfs_cat_delete() would not decrement dir->i_size and would not
   remove the thread record.

   Ignoring the error is safe, because no node keeps a wrong max_cnid.
   A value that may be wrong is set to HFS_INVALID_CNID and computed
   again when it is needed.

This patch applies without conflicts on top of the two patches of David
Maximiliano Hermitte for fs/hfs/brec.c that you reviewed. I tested it
there too and found no problem.

[1] https://lore.kernel.org/r/07171709744d5cfd1bf68cf23815b3bbd73d14d3.camel@dubeyko.com

Thanks,
Hengyu
