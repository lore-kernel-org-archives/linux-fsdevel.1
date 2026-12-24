Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102616;
	b=KREmttv5Bw3cTj2aaDOkZ3/YWd9enhil4TbRrz2JHl9y5gJnfXQGEDdZ9NdFDlL9oEbY
	 z4YYRAIn5JoCFAinX1IRBjH5L7hSdLAqddGR+2ot2ZrlxadBztnNiZbeq3lGlb8zLyOjH
	 RapuFmtZzMfp45p10R448y3UjI61LLHDZmoZNBo4hjqo49l1k7e73YtFZAfZ3QY+IV84y
	 3yGBc81ZMjTfGpXqe1wNJw8LpC8OcYQALm09XGKQ/b99Q9WXa6JxCY9MDJDFE653YKTvF
	 2kDqiJgS9hfeMi12TDpfn+0W4pZsI1Ij8+NAMMcRPBCM2Xf4v+y+cxNIwLvq9d4KRRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102616;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=I3AjH84q+pQ90g+HA3cMB0DRJ+Tb7qyR7uJibryk8Ew=;
	b=2f27EmYtOqYk0T1VLopodCUVXgPyaYccr9PIREjnpT5t+cS6lvvi4FTVoxLIMkUugR2v
	 qmigCBmUytkk08o+Cv6GZBQfpdGwv7s2QqHWHeTrz6LXo7rfJEEC8hXJU0hQ5WfGjigRM
	 KYJlXPrL82gaFouZFQxjNUbLCEyvoCPh3Xz5yZrPvLCYt0T4Njld1uoePwFc1EmoYLi/B
	 ntLXJvHGYN9KQcJDRaoX9FGdBlEBux7P3hMLV46pbvvSWTUZ/cDtOBYnWqCiuYKtwfPV6
	 bkUFFfjqJOk1XuxB9Kx6etn0JMyRMkWdNZcjRpQT9vavgVb/mbk63Kh+yv2BT0BHrtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U8Fspu0p;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835BD606A31A;
	Thu, 24 Dec 2026 08:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 835BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U8Fspu0p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=I3AjH84q+pQ90g+HA3cMB0DRJ+Tb7qyR7uJibryk8Ew=;
	b=U8Fspu0ppaOu3K1lQa6NkS3QfKLxOx8ppM7jqeGjJtG8B4uBR1ooac0FgRhEAU
	XCLoiKTBSu6UqtVsKB4EGGg6gggWAI7yCtXkpABNmSBdrKchLXHn+m/wyEmRP/My
	w3RspRZc43SfKmPBgurNrX88cMYq3u8njmnKgCJP+tcNo=
Received: from [IPV6:2409:8950:7a7:782:c2c6:aa3d:dd8f:a2db] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wBnRRFF3ixrsx7mQw--.2562S2;
	Thu, 24 Dec 2026 16:56:37 +0800 (CST)
Message-ID: <7012c5ee-df6e-462b-a6a4-fec1f03a16cf@163.com>
Date: Thu, 24 Dec 2026 16:56:37 +0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ntfs: check attribute header length before reading
 length
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBnRRFF3ixrsx7mQw--.2562S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tryxCF1kZr4fCF15Jw1fZwb_yoW8Cw1kpF
	9Ika47ta1jyw12krsFkF4UJ340q348CF1jgrZ5ur1rCF95ta4ftry0g340qwnayryrKr1r
	tr1Uta4xAay7uaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UxpnLUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QWueWss3kUX8AAA3A



在 2026/12/24 01:58, Ruofan Zhu 写道:
> The do_next_attr_loop label in ntfs_external_attr_find() only verifies
> that four bytes remain before reading a->type, then unconditionally
> reads a->length at offset 4.  A malformed attribute record with only
> four bytes left before bytes_in_use reaches past the end of the
> resident MFT record and triggers a slab-out-of-bounds read in
> ntfs_external_attr_find().
> 
> Require the full fixed attribute header (type and length) before reading
> a->length, while keeping the existing early AT_END handling.
> 
> Fixes: a198a0c4b898 ("ntfs: add bound checking to ntfs_external_attr_find")
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
>   fs/ntfs/attrib.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ab27cc..97840cc 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -1469,6 +1469,9 @@ do_next_attr_loop:
>   		if (mft_free_len >= sizeof(a->type) && a->type == AT_END)
>   			continue;
>   
> +		if (mft_free_len < sizeof(a->type) + sizeof(a->length))
> +			break;
> +
>   		attr_len = le32_to_cpu(a->length);
>   		if (!attr_len ||
>   		    attr_len < offsetof(struct attr_record, data.resident.reserved) +

Hi Ruofan,
    Thanks for the patch.
    I reproduced this on the current code with a KASAN kernel: an
attribute-list record whose last attribute declares a few bytes more
than it has leaves 4 to 7 bytes before bytes_in_use, and stat on the
file reports a 4-byte slab-out-of-bounds read in ntfs_attr_lookup().
With the patch the lookup stops before a->length is read and fails with
the same -EIO as before. A well-formed record with an attribute list, a
500-file directory and symlinks on an mkfs.ntfs volume behave as before,
also under KASAN.
    Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

