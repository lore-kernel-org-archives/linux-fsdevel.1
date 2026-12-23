Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036004;
	b=iCJngFh2FcEIBsE9JuffjtazL5GASP2AYs69Dbym72Ul5EUHqhuO80vzqgN+uoHg63uT
	 qshxSxfk5adm9cuGVsD5u/FqZXK1wVIgXGR9tgycEtIqzBb626o9Za8S+Fil+wHW8A6PA
	 qS2Vvcj4l/pY/s4JjHB2gK8sxPg68d58CsC8q2gaCtn96j4k6TSub8RejEqJ5Bz8PYlI3
	 +JBkw/4AReiUkROP3JG/eiQJzEhYGZYNpKRtObzxYkwYSs0WcB+QMwKKLnjW70t4Mouz7
	 sfUBTJE7lHo24D7SH/MttQXimkKFe8Egxh6yMwWtwogKD0dmfDJQUQrMe+SutyEV7ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036004;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=nPwUcvgMekhOseCuyq5v+PMieATi/2faoWVSzinsfkE=;
	b=weZVTC2g5uiZZX1wV2FjNQB2elGpBGQfWdq6wefGorJlm1jGdBbWzuRx/SqCbMFDSiYT
	 jmGVMGiiDjAqn3xGllwXB2O/bf80O+mehY6zSoIjh0h/sN5EHcidINtkm9dB6hPTqhIX1
	 QwC6bvbSC3dxwpfA2uMnAK3p5Y9BOke67BrWj8gbJxtPkFRWFE0HO5LBjfzPx615ALeJx
	 FF4fj1riA0SN1/S1F0rPtNoAqCcgqIqzxy+U/dI8GPfP/O76qpnPi+MwKY13cTkkpk6rf
	 EBtKTpdqo380lpEP0OvOFrNQK6u71ZPUI4C9ouQxkk7MXtpUu9rVQPiqstMiEBfr18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdOHEQth;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA33A606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 14:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdOHEQth
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AC9F1F000DB;
	Wed, 23 Dec 2026 14:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036004;
	bh=nPwUcvgMekhOseCuyq5v+PMieATi/2faoWVSzinsfkE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RdOHEQthAcksEVf97FvtEFyJEgSz+Tbq06QiHDJzhL/syZhpQqgk/tCVevjpMsskD
	 c38MqW8OvqNY3PaPac8zN3k1Wlk1nZB9lQMgsoUsYL2iBeblf5LGpOkEi9MRhaQw2i
	 7Gr2iKQDoOe6DMfmki0xaWAIobEZEN83ay+EAGJSnvcCcneB3THuT413xnCUp2aKr3
	 Ay/csl3P6RjnwqE8i6TNnyTdIKOXIvLkUFnif4jF419Yon8HcER5+cTt6jqwiTUJMI
	 qHso8QiLNgT8koUJW9MwgF8740tsqGWikeAbyeufOMg2Gdl0MkKOzZtB1SwaaA2wMh
	 EGMspbSph6tSQ==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 80C2FF40066;
	Wed, 23 Dec 2026 09:26:43 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Wed, 23 Dec 2026 09:26:43 -0500
X-ME-Sender: <xms:I9ora_MBR_I29id5GFoDJzfBp2Rws4FZSxDErLBTiw9lEKjn0its_A>
    <xme:I9ora0z6jlWh2vJDSMjF6dSDcj0x_7ENoldDtcC1W12avR0933xc1kB4vu8EF8FIw
    Vp7zwcQf9nodjBpGKtdf_x0AfocDSN1mqyLIP1YwYPeZUBsNodXjJU>
X-ME-Proxy-Cause: dmFkZTFjZAV4To2hqO6Y47ik8O0MqLX6B6mVN76ApBLwBygQ60NfFxqAd0RUaTtWk/jtLj
    6XJSKUKSIiLEvaZ/RIBbTOlXlHEYtTyy2+HVFbyR7iCcuRO4CNSyjju/kvRyH+4sSXcNPl
    zaBXiiloidu3yrT3SocSluqCxoNmkjJ7x0jewRRL+aU7RsDrkgk1aaTSK2voc1Twf7OHGv
    +LmEZrnOcS7th+C7xPr4F0UvFEbTTEyYfrizP/Yp9/9yxAyKs8JdwQKMwPPL5AzPshmltP
    Gv/+rQ4IiFR3o0+fXOpWUl20N/JqUPx4kmY+08X3HN1V1V9xvNDg/8wkI/lO/Oi+YH1jeh
    cZWcb2sijg9GwuBq071L6/TQd6O66s+VTGInMiYBh7H14F7waGrPOQl2t/ebRQAejplDVQ
    sXinxlY+QGh0R1I6PbVo9bdvrCJX9ntV+1AEHqqY5kllv5qHZaDk/+wdNBIbl8OR+PcHS8
    6NGbNEo5ZMqlGb8Zf65wj3hMhy6gleKkvuAbxaq86u9y+LS3QEOP0IidN0cCQzkohTCtHI
    gm7Q/FTMnO/h8GZVlXYsjiqpS20QtctLFRoNwp3Pkvy9AMBtHKHy4ASqtV+shBWfp3MKnc
    YEeUBn2e9rAWUbAWx3//4dKR7VDgasj6eH/PWXIyb5vFQDRqCBrkSBTIoNIA
X-ME-Proxy: <xmx:I9ora-HDLX2cFOxxiHkUOc_H8DxRVL04ThTTgGsRIfnnRsGjkIGUiw>
    <xmx:I9ora0NktpgWSdDVNvrzE0gukOc9ZaF0R83qGXGBGkcLRAnO4egqiA>
    <xmx:I9orawsrzZ6cWbZQURiXe1bEbh0ZhWuqvlYgdsjMiEOWo7vLfc5ylA>
    <xmx:I9ora5WELgYU8XADSoYxoEPJQM6kk1D3FfgUSzOoZqfON-MLU04Cmw>
    <xmx:I9ora3Q4XOXI2R999umWBqA9XFJO8XzCPyE3574tt4RPJc3vy8GEwm_w>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 5611B780070; Wed, 23 Dec 2026 09:26:43 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AtPiKpnLDvzk
Date: Wed, 23 Dec 2026 09:26:23 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Showta Ishizaki" <zakinko@snowrabbit.org>,
 "Christoph Hellwig" <hch@infradead.org>
Cc: linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>,
 "Andreas Gruenbacher" <agruenba@redhat.com>,
 "J. Bruce Fields" <bfields@fieldses.org>, "Christoph Hellwig" <hch@lst.de>,
 "Mike Snitzer" <snitzer@kernel.org>
Message-Id: <0f7d4e48-6c6b-4c71-9436-09410421d935@app.fastmail.com>
In-Reply-To: <20261223-acl-reply-hch-1@snowrabbit.org>
References: <20261221112732.23296-1-zakinko@snowrabbit.org>
 <d3ad0ac5-5666-4475-9a4c-c5a04ef0e6f9@app.fastmail.com>
 <ayk0JP-aCenlzl6h@infradead.org> <20261223-acl-reply-hch-1@snowrabbit.org>
Subject: Re: [RFC PATCH v2 0/3] NFSv4 ACLs between filesystems and nfsd
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Wed, Dec 23, 2026, at 5:28 AM, Showta Ishizaki wrote:
> Hi Christoph, Chuck,
>
> Thank you both for explaining this.
>
> I did mention ZFS in the cover letter, and the inode operations in v2
> would have been open to any filesystem. I understand now that this is
> not acceptable, and I am dropping them. I am not proposing NFSv4 ACLs
> for the VFS or for local filesystems.
>
> I would still like to ask about the re-export alone. Christoph, you
> recommend a userspace server for it, because translating to the VFS
> semantics and back does not work out. For the ACL I tried to avoid that
> translation. I have reworked the series so that nfsd hands the ACL to
> the NFSv4 client directly, without going through the VFS or a POSIX ACL,
> and the server underneath decides what it means. All of the code is in
> the client, nfsd and nfs_common, and it has no interface for other
> filesystems.
>
> Chuck, in March you wrote that you recognize the need to avoid ACE
> mapping when NFSv4 is re-exported, and that you would accept a clean
> implementation of that. Is that still something you would look at, given
> what Christoph says here? If so, I will post the reworked series. If
> not, I will leave it there.

IMHO, the community's need here is handling the ACL re-export case.
Re-exporting NFS is something lots of hyperscalers already do, and
they carry out-of-tree patches to implement some of this. It would be
better to have a well-maintained implementation built in to the
kernel instead of the current menagerie of floaters.

The common approach to security labels like ACLs is to provide VFS
APIs that enable filesystems to publish support for them, and NFSD
would then consume those APIs. So my hope is we can see a way to
navigate the minefield of protocol standards to get the Linux VFS to
support NFSv4 ACLs.

The next step might be to understand the specific concerns and issues
around introducing NFSv4 ACL APIs to the VFS before proposing a
particular approach.

PS: Supporting Windows ACLs should be a separate discussion. I do
not deny there is interest in that, but adding that larger scope
to the NFSv4 API question will not serve either cause well.


-- 
Chuck Lever
