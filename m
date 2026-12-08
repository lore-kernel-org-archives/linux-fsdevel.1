Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701282;
	b=vjon2Bxer9cc3IODml/IYQLHcdUrSd/dpEEGAzXyVYmtue/VkkKHUMRtCtU34a2EXvkI
	 1ot0QX0Yr+G7tWfPyfhLjzHR2B1SEETb1drXOBy9yfGfyMmW5pKi+hS6VHn56NSUPknDF
	 qgwUc+Nl7aA+AMISvqZP4lDY2muT2hTONnOskL5Lv/OUotSDsh3KFVm/773ozUGghet74
	 1Op2c/VC7TWnSYE4hWeOH8QpMSyJv4JJHHP2IsPugRgxGTHxsyp+UgHs08XaqXbi1ZvI/
	 ngJJk/nN+EZkUP8RZ1yVMalZP8O12VF88i1mVLkOfGvl1VnFgs0KmIYg59JWJ38yylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
	b=PorK0hsKokjWpXlx7YbZdRcPmtaFYcNf8Lw0sk9jGcsrEODwoazEUaLCK+i8v38TRQ9X
	 5a1ytTj+N22zYKHbHWTtaeGtOqsWEngO+tLHdy8gAH9QQhbBPFlm8QUigxZ/rN3STlhhx
	 ULV4lmFnSRrQCGCPUOYyJRw+He/NX+Bo16hn9MkUSSxHroKsGnA5fDqvCh00NcxNsMvw6
	 j/jFeMbdYoVNcFln0tKaxJjoMSo7QPBAHH5iIh+qZVz/0s1Wx4jyB90fm8fOwYzLrG9yy
	 CSxavORMu6Ije67m55VsVWW0X8dwsiH0XIg6y+UAQs1hszU5Vym+uFRKnWsaWNHGUbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaRDcPBb;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C321606A31D
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 03:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C321606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HaRDcPBb
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce12248de51so1643591a12.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 19:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701282; x=1797306082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
        b=HaRDcPBburXw08nRLyABytefZCWvtSq1D0BoGmMwqnz8+1UpsKTAoQmr+cDPN7VLtD
         gyhpUQoxnHaTf+Ie0gTvDnDYkKyHFzhNCUg4z5Cp0NcvnmRtEW7XKKWEv61mgYQF7i/w
         XApHZFgQMQOWSpOKpwD8mYve2rCnBkpzjZvuEHVgW8eUidPaKJ5gznj2oIS68jad1mt5
         t0SSdKX5eP9KhSR8SK1JdpjgNKh4n1HqOyJdF9GigPaLG4hjlTnihm7mPP9+eBG1tYbu
         BpzbUYBOXqeKaGyDT+v6tY+F2Be9mTCAA1inWAUV71s5rhBlBt/qHgSUMUeCmYZj1KQ7
         P4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701282; x=1797306082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JfH+c9WMJvU0OnPvFznIuAtxcu3ubIbNaGI1TIZ0I9s=;
        b=y5VNA2Mz7zXX4m+ogJNMxdwxyF283I7uvEnVNqghdDMsMdl0FoE/cqXpnYCV2GTLM6
         jnBK3eNcOR1dQ2LsD32s9m8syt+R7yfmS7Wo4oH1b35xXN9QGya/TjNF3XLR/P9m6yAo
         bzOAyOiEnDRM43oTLcESEnU4RtiB8PE1h7Jbp8EEOe/u/dnDi0of1o+qJiYFZ+FX98WA
         BPTb2P+Nxhr69i0xAgkdm+WLQ/U2AaEU8zfEEWbSkwCXL+XesCfJdV248jq+p4V98J2A
         wrYXNmkh/1ZuSulp2e0Qi/skS/4TVF09taHce1fQ2ouq1JXEAMq8cfoWHHmx4ukvJIf0
         NNqw==
X-Forwarded-Encrypted: i=1; AL+hErH5rETuaq4N8/SU7r3msxS5wKmu+o2XJpQsL9gakL0qiLto+J56Jk4J+NQwwuKE0tZ8dg5uRttt3DB/7nnI@vger.kernel.org
X-Gm-Message-State: APuU4Z9PvujXEu+BNioQIR5lHkKFvv/zt7r07Cak22KzWVqKc3V4HUOh
	scK+oiSh8nL4Cd6pOyM1O3oDu2JfDhBTwimO1XqSGgzd3SuABRya0sXZ
X-Gm-Gg: AZFdTZf2yO0YSwUlOY3O1aiDcwYAXd0WG4FpfCPw+2I5hB2QNHZOmPDbfCV9VkU3b/8
	Ehhw2xHcY71hzMcbMmYCtrkkK2q6QgHwtz8A/1apLlXumtz35m8fOi9pKbhj/cuvVjBMotahrks
	QCdCZocPqXHoGCGVSvr2qCtpeXx7oUYPsCpWyr9BTqxme5D1sBMB0I1TLmnxscSR4AKbONrgG/u
	ThRl3Q0TWMFd4KeMIFa6jGGhAct8nsxyEiAcAYlNNl1IhiiQ/slbpvZMCMmSzEpEPeGNhd9RXpm
	pqa3b/RSfQ0EXcN2AUKmyrKZEtgBnhLRfrP534N0KKP38Dzr1HPHVNN8S8LSqrRiTJHEI42SN8Z
	l3JUEcOirb7P8b0zVAzD6YmI2D/XauZWW2TpsVn5Ung32S+yLGEFPYpKpoiVcAhYgvWhrXokl+M
	uqW/N1H3l5uEf6WbaUrbOZ6QlFqNsFGVYH902xHF7aZnifl2jcvh5is9liu9lKo+H4t1Im/mAZ4
	yxA4r009gHjzZatX/Sf5gnI4Gy1Hwh8fq7gSrq60Dp43TayEA8TkerNvPWiDBJ1s4xYUUSVFSpX
	ncRYH2mKcRkzZRIjHQxydhybxmlOrFguUEKJOqWijKsTPnTpJqbqgdS3Irq7
X-Received: by 2002:a05:6a20:4f1a:b0:41b:5b56:2474 with SMTP id adf61e73a8af0-41b5b562821mr274466637.41.1796701281744;
        Mon, 07 Dec 2026 19:41:21 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237bb41bsm5565747a12.20.2026.12.07.19.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:41:21 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Carlos Maiolino <cem@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Sergey Bashirov <sergeybashirov@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] xfs: factor the mapping of one pNFS extent out of xfs_fs_map_blocks()
Date: Tue,  8 Dec 2026 12:41:11 +0900
Message-ID: <20261208034111.5-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201081728.GB26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com> <20261126-xfs-nfsd-map-blocks-v2-1-6d85b1388739@samsung.com> <20261201081728.GB26856@lst.de>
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

On Tue, Dec 01, 2026 at 09:17:28AM +0100, Christoph Hellwig wrote:
> > +	error = xfs_bmapi_read(ip, offset_fsb, end_fsb - offset_fsb,
> > +				imap, &nimaps, XFS_BMAPI_ENTIRE);
> > +	if (error) {
> > +		xfs_iunlock(ip, lock_flags);
> > +		return error;
> > +	}
> > +	if (nimaps)
> > +		xfs_trim_extent(imap, offset_fsb,
> > +				max_t(xfs_fileoff_t, end_fsb,
> > +				      XFS_B_TO_FSB(mp, XFS_ISIZE(ip))) -
> > +				offset_fsb);
>
> nimaps must be non-NULL here (I should have spotted that in your
> original patch adding the check).

Thanks. v3 drops the nimaps checks from xfs_fs_map_extent().

> > +	*seq = xfs_iomap_inode_sequence(ip, 0);
> > +
> > +	ASSERT(!nimaps || imap->br_startblock != DELAYSTARTBLOCK);
>
> Or the very original addition.  IIRC we used to have a corner case
> where 0 nimaps with a 0 return value could happen, but we fied that a long
> time ago.

The ASSERT loses the !nimaps part as well.

[...]
> > +	if (!write || (nimaps && imap->br_startblock != HOLESTARTBLOCK)) {
> > +		xfs_iunlock(ip, lock_flags);
> > +		return 0;
> > +	}
[...]
>
> Maybe keep the original flow here that leaves the alloction is the more
> exceptional path in the branch?

Will do. v3 keeps the allocation inside the if branch, with the
unlock in the else branch, as in xfs_fs_map_blocks() today.

> > +	error = xfs_fs_map_extent(ip, XFS_B_TO_FSBT(mp, offset),
> > +			offset + length, write, &imap, &seq, &update_inode);
>
> Passing the offset as FSB and the end as bytes is a bit odd.  I'll
> see if there is a good reason for that in the next patch, but in doubt
> we should avoid this if possible.

The end was in bytes only to keep the byte comparison with i_size that
xfs_fs_map_blocks() does today. v3 passes both in bytes, and the loop
in xfs_fs_map_blocks() turns the end of each mapping back into bytes.

Best regards,
Daejun
