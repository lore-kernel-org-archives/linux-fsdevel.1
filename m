Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113844;
	b=0myADVA7YiKbNtQxHIVVjSFzmu8olOTJ1jxHkikNj5EWel/TObqe3AgBP7keqSYO4o7A
	 gI4VZyWiPWxlGCPs3Xua9pq3q7rlkLTM5LZT5FCsFiqIoPHX5KxYX3tdf22ZC3vDXd85Z
	 h8jQvVjZnoqaq8Mu4KJ/htN8NpPzEOZCmHScSad6gMZ259poRoDEQHM2r9MxrdZE1BILG
	 FO1lHYEh76OW3yT2955rdErgALu3RTp/+vgKhGDeImh4pNDuCL8GB8LK1GEZ4SU3fqXEE
	 B2x+VLYA5iVjmXu60b8OXXdo6lkog8krtI3geSmpUpFWbFUdY6FHrURmgt4ibFjjjHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113844;
	h=DMARC-Filter:Received:DKIM-Signature:To:Cc:From:Subject:In-Reply-To:
	 References:Message-ID:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RqvXpEoqPj50UyDL56aINwdrrrG9jjjiu259P54rkMQ=;
	b=4KawIIc7BCzqhq7UK6YQpgFLm3TUHAsSA/7ZbIEinwhWCf17IvVzmrVkUm36PlqEScdO
	 rg+cgKDg+VICragQ2wJwNELmMgFDxOIB7dI2imOWRnm2SIoKiSau0aYDTqm9Ks/NFEd81
	 wCZBMxQOdCTG9ozyjBIeb/eM9JC1Eh2n6GvgzauJhEQY9vH+bcr1HY6FiWLdbyzV72VnR
	 8H22b63ZJx9d7QPIcwsL3v8hQtYhVNKDvMK7fTmQm5Rsknlb3P/AL4W1JDfcCa7VszuhP
	 ZSfBVnQu6rV+zKj/khbawZiPlCYqL65I5GCfLrSfyu6y4PxY+X4iBGalBEwD+X3GRhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=J4uFMYM7;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E62D606A31A;
	Thu, 24 Dec 2026 12:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E62D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=J4uFMYM7
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 003BFC9313; Thu, 24 Dec 2026 21:04:01 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798113842;
	bh=RqvXpEoqPj50UyDL56aINwdrrrG9jjjiu259P54rkMQ=;
	h=To:Cc:From:Subject:In-Reply-To:References:Date:From;
	b=J4uFMYM7ztUGFcXiWKUv+KVkfLfLkfmBB0OHVQNzAGMi4dcmWopRfODpuQDFRl4Er
	 uzHQJ9wO6lXuacSKXXJ8SNt2AyHIANtLob7FUs98gYhLnp8q385VbUw+DwP5dnlljB
	 81I4QcwmcGEuwT9jEeakItphf8Eoo6ofzmj/GCLha8ZXpW4mljINPwO0h8ZiIFgYJv
	 7ehXOAbM60iPXQsskdQJAfAnt/uyTL7OCs3dBUPbE2NmQC9H2EBK/HC29PCKT7eGlU
	 /er2protGX62TwueRZUKJDvB8O42Hj272jE5/yCDC9mmbltaRRx79ig1rJbmh8SX1g
	 1u3RQNFN57AQA==
To: Ali Ahmet Memis <ali@iusegentoo.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
From: Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH 06/10] ufs: fix fragment relocation offsets within a folio
In-Reply-To: <20260801225530.148386-7-ali@iusegentoo.com>
References: <20260801225530.148386-1-ali@iusegentoo.com>
 <20260801225530.148386-7-ali@iusegentoo.com>
Message-ID: <20261224-ufs-re-memis-06@snowrabbit.org>
Date: Thu, 24 Dec 2026 21:00:15 +0900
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

On Sat, 1 Aug 2026 22:55:26 +0000, Ali Ahmet Memis wrote:
> The tail of the relocation ends up past the
> end of the new allocation, which is only count fragments long, leaving
> dirty buffers pointing at fragments that can belong to another file or
> to metadata.

Thank you for this one. I ran into the same bug while writing to UFS images
from FreeBSD and NetBSD on an arm64 kernel with 64K pages, came to the same
fix, and then found that you had already sent it.

For me it was the metadata case. A 40 MB file written to a new filesystem lost
its first indirect block: the moved tail was written over it. After umount and
mount about 20 MB of the file read as a hole. There was no error, and the
filesystem was marked clean.

I tested your patch on master with 8 new images, UFS1 and UFS2 made by FreeBSD
15.0 and NetBSD 11.0, with blocks of 4K to 32K and 8 fragments in a block. The
test writes 42 files into each, 40 of which grow a little at a time in turn.
With 64K pages and without the patch, 41 or 42 of the 42 files are wrong after
a new mount in every image where I could compare them, and fsck_ffs reports bad
blocks in most of them. With the patch no file differs in any of the 8. With 4K
pages all files are right with and without it.

It still applies to today's master (902b6b938e50) with an offset, and builds
there without new warnings at W=123 and with sparse. It would be nice to see it
merged.

Tested-by: Showta Ishizaki <zakinko@snowrabbit.org>
