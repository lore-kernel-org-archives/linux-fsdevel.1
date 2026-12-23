Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991432;
	b=SrKn52eBU6CfgZMHLhAOiQonTWcTls0Pjllz1KHUSkxQ+1o/4ODTK42CvNyFVv3wmZJR
	 UaRu2FPDNwJGAufXKMz+F3w12NFdgjXdh2mUcZCsOGGXZP6KWoQ5SuQr100rfY0j+fT6e
	 42E4TNuBO6RBxu/LZ12uyJxTgSaLFNXugBkSRV5nJhhWHaCruwbUXmSRhA06SQj3TBSx9
	 laB7SEcbiLbA7lfKlgFy3w4jq4JstZSBoCFtbfyTlQG2C7Av4zsvKBoAcxLUCD81UGtli
	 4n6LjZY/RnC8vLj2D1YGZsR+SsP2vRPiL1FwVUYJfWjxvwnAVUxwn0RzHIdbm+mCg+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991432;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=ka5TGbHl0MGPIKgCfQsTbqP0Poips/3oec5Tg62i9kM=;
	b=aN8axWWa8T54GRPTYLFvutaziTA+4uosNBEz/k6dih91FxuFCiFwSB4NWUaDx/s7d3+n
	 wiqvqbKnitQYXOdooJNPu8ZBFft3MQB2fzWEwOonZjfVbpPp/uFqgwkV3yfhYaNES2Bwn
	 9T5873F2oMhRq7/2Xi6fnWpg+PNSQBDTqTaviOLzrlkuu5b0VKdo+NbwpBBdFXAoOR5+Z
	 dLmp9WtxslkCGzZ1p0OIegHLZFDu/XzJ4e3rZoDvtUoqTLF6XTWV5Fckk4ihdKYopRPzr
	 TrRkvarmdf8hD1F9g4EYi8PPFuf91Wrl3fZz3XMW8EqqQvWERl/vaUREjWh5JGXuoPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0HuvkP2l;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9331A606A692;
	Wed, 23 Dec 2026 02:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9331A606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=0HuvkP2l
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id A2400C92F3; Wed, 23 Dec 2026 11:03:50 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797991430;
	bh=Mih+RxtNgLaZW4/A4++Wsbr5ipqhq/edlt5QELyp2/Y=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=0HuvkP2lDCCJntmRlzIkrA29ycgAMP7bweA74mtWc65SV31hMH2ESB57CDG/ki0bm
	 TU0xEe5Ph2FaE8ai4ZXdIVxgCdFNL7jyN89HQDtVjyA4HLTe8hpE0Jt4BPfdGVvNtl
	 /xpGV9XJIuOJINafDfi0mVEy9Z1Wp/MKXosnCZKEyNTL0+qW7beY8CXNjvcfPhGH26
	 J10HD13C2j0BY6GRPhdTM91NDKYa3pww9U5oYN3FXABUlUIeCbiZA6XSm3v0cJXskt
	 lsZ/nHnAl3/TuRKvIz5ifLq36rlERucNhC1XU0x1qlv4ZZLZPoGK8/SA51jIPYDnQD
	 rFmQQ7oACySjA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Richard Varone <rich.varone271@gmail.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 1/2] fs/ntfs3: reject mapping pairs that start inside the attribute header
Message-ID: <20261223-ntfs3-03-1-v2@snowrabbit.org>
In-Reply-To: <20261223-ntfs3-03-0-v2@snowrabbit.org>
References: <20261223-ntfs3-03-0-v2@snowrabbit.org>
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
Content-Transfer-Encoding: 7bit
Date: Wed, 23 Dec 2026 11:03:50 +0900 (JST)

mi_enum_attr() checks that run_off of a non-resident attribute is not
past its end and not before its name, but not that it is past the
header.  With run_off inside the header, the header fields are read as
mapping pairs too, and whatever packs new runs at run_off writes over
them.

On a crafted volume whose empty $DATA has run_off 0x10, where svcn
reads as the end of the runs, the file opens, and writing to it fails
with mi_enum_attr and attr_set_size_ex errors.  An attribute shortened
to its mapping pairs would be cut inside its header.

Reject run_off below SIZEOF_NONRESIDENT, and below SIZEOF_NONRESIDENT_EX
in the first segment of a sparse or compressed attribute, where
total_size is kept.  ntfs3 and Windows put the mapping pairs after the
header, so a volume that mounts today is not refused.

Cc: stable@vger.kernel.org
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
 fs/ntfs3/record.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/ntfs3/record.c b/fs/ntfs3/record.c
index d7785f9..1554838 100644
--- a/fs/ntfs3/record.c
+++ b/fs/ntfs3/record.c
@@ -327,6 +327,14 @@ struct ATTRIB *mi_enum_attr(struct ntfs_inode *ni, struct mft_inode *mi,
 	if (svcn > evcn + 1)
 		goto out;
 
+	/*
+	 * The mapping pairs follow the header.  total_size is read and written
+	 * in the first segment of a sparse or compressed attribute only.
+	 */
+	if (t16 < (is_attr_ext(attr) && !svcn ? SIZEOF_NONRESIDENT_EX :
+						SIZEOF_NONRESIDENT))
+		goto out;
+
 	if (is_attr_ext(attr)) {
 		/* sparsed/compressed attribute. */
 #ifdef CONFIG_NTFS3_64BIT_CLUSTER
-- 
2.54.0 (Apple Git-157)

