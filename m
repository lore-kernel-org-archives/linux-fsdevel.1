Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096177;
	b=t7v9KnUpJlZDi0QXHywPljzrV0QcT4qJAoUFnG2gz6/E4VyJEYrxLaP/K8TO3nyArrou
	 zU9fozvceFObdmmVjhtc87DyEKXfj9tAWCYRJWIpi47eH3pZXlp7p49B8vxvajJ7N6Isj
	 LbZRKqSy1yVirDNTJF1TTdB5DzHKs6d1NSIyj5+/6xhSxpSI7uLq3YDrhia7HFc13/F9Q
	 1QzT3E1z8RbxDEdgks6KzurcI+JIzrhcBKAq54HT6d8kDPwWnycRk/JvbM1EwX6js3TjP
	 xJpuR8tnwtCJ3cZkmvT0IZPNP5wSPVZ/i4RJNSAXoB3COYPZjj1ZJWN2djBMsSfp13A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096177;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=9/EOxuYVvaEJA1BL/fd4/XkuoCF5l0mKt0xhSGa6G9E=;
	b=Pm92JoYFXwdWQo0mLq9bm3J8Ju6yCwGgdlXp04JGqoVvdig1wfMfvoTQfAZuSKGvtFK3
	 QNGFnQHVT6aCYmM7ukmGvIXuFt6jwNmdqrKIsnyiCBPrZugyk/Wyp3ZBsQ0NvSiXxrysT
	 7HF3qmJORUkqlRwjnMhK3JYmLRj1ra4rYr4A8e/iCXgqetsfkZzdUxEU9Z+LVBG1MGBYh
	 Q+QerxiaAc3WTQaRwYjXJTbnsR5hLsf3K46LfLuou7EC2U2d91mykLnUcbJOZ0f0XbrsB
	 8RAhLK5T1hrBnYxyZ1DxsASE0spFwrzHedffIJnGH0UsBeiRVEOwLMEJB1SItna5lpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YY14EUq3;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47056606A324;
	Thu, 24 Dec 2026 07:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47056606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YY14EUq3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=9/EOxuYVvaEJA1BL/fd4/XkuoCF5l0mKt0xhSGa6G9E=;
	b=YY14EUq3hLS4vcbOYKIjxMtxueq4SrcsSh32WTeouz/IdiPrGHqpIQsvMZW2rm
	yQwY0MNCa9jWebDC3Un5cXl6wXyqLVJ/NkRCFS3+dgKfmCq4QJhyDFs1LsvvqxBW
	oLjP7hLMXiDAmqIlf03r9B8mtrGZplEFIypuiN75dsOzQ=
Received: from [IPV6:2409:8950:7a7:782:c2c6:aa3d:dd8f:a2db] (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3_9UaxSxry6jLQg--.55023S2;
	Thu, 24 Dec 2026 15:09:15 +0800 (CST)
Message-ID: <9488ed12-da01-480a-944b-900dc2e80df0@163.com>
Date: Thu, 24 Dec 2026 15:09:14 +0800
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
Subject: Re: [PATCH v3] ntfs: validate collation rule of view indexes
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261224011549.58785-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3_9UaxSxry6jLQg--.55023S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3ZrWUZF17Aw43tryxKw13CFg_yoWDWrWUpF
	9ruFn3tFWxJF12yFsaqFWUXFyFkw1kKr1UKry7W3Wxt3Zaq3WkKF10qr1Fgr95trZ5A348
	XF4qq3yDGa1DXFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UxpnLUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RtdKGssxRtFiQAA3S



在 2026/12/24 09:15, Ruofan Zhu 写道:
> The $Reparse and $ObjId view indexes are expected to use
> COLLATION_NTOFS_ULONGS.  A corrupted index root with another collation
> rule makes the lookup path call the collation function with a key whose
> size does not match, leading to a stack-out-of-bounds read in
> ntfs_file_compare_values().
> 
> Validate that extend_sys view indexes use COLLATION_NTOFS_ULONGS when
> loading the inode, require the MFT_RECORD_IS_VIEW_INDEX flag for the
> $Reparse and $ObjId system files, and reject keys that do not cover the
> file_name_length of the file name attribute in ntfs_collate_file_name().
> Pass the real attribute value length when updating file names in
> ntfs_inode_sync_filename().
> 
> It is still possible for a crafted $Reparse or $ObjId inode with an
> unnamed $DATA attribute to skip the view index validation when it is
> loaded.  Reject such inodes when opening the view index, validate the
> index root and entries and their collation rule in ntfs_index_lookup()
> and ntfs_read_locked_index_inode(), and reject unsupported index block
> sizes before using them.
> 
> Fixes: af0db57d4293 ("ntfs: update inode operations")
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
>   fs/ntfs/collate.c   | 15 ++++++++++++--
>   fs/ntfs/index.c     | 48 +++++++++++++++++++++++++++++++++++++++++++++
>   fs/ntfs/inode.c     | 41 +++++++++++++++++++++++++++++++++-----
>   fs/ntfs/object_id.c |  9 +++++++++
>   fs/ntfs/reparse.c   |  9 +++++++++
>   5 files changed, 115 insertions(+), 7 deletions(-)
> 
> diff --git a/fs/ntfs/collate.c b/fs/ntfs/collate.c
> index 5417288..02d1b9a 100644
> --- a/fs/ntfs/collate.c
> +++ b/fs/ntfs/collate.c
> @@ -90,16 +90,27 @@ static int ntfs_collate_ntofs_ulongs(struct ntfs_volume *vol,
>    * ntfs_collate_file_name - Which of two filenames should be listed first
>    * @vol: ntfs volume
>    * @data1: first filename to collate
> - * @data1_len: length in bytes of @data1(unused)
> + * @data1_len: length in bytes of @data1
>    * @data2: second filename to collate
> - * @data2_len: length in bytes of @data2(unused)
> + * @data2_len: length in bytes of @data2
>    */
>   static int ntfs_collate_file_name(struct ntfs_volume *vol,
>   		const void *data1, const u32 data1_len,
>   		const void *data2, const u32 data2_len)
>   {
> +	const struct file_name_attr *fn1 = data1;
> +	const struct file_name_attr *fn2 = data2;
>   	int rc;
>   
> +	if (data1_len < offsetof(struct file_name_attr, file_name) ||
> +	    data2_len < offsetof(struct file_name_attr, file_name))
> +		return -EINVAL;
> +	if (fn1->file_name_length * sizeof(__le16) >
> +	    data1_len - offsetof(struct file_name_attr, file_name) ||
> +	    fn2->file_name_length * sizeof(__le16) >
> +	    data2_len - offsetof(struct file_name_attr, file_name))
> +		return -EINVAL;
> +
>   	rc = ntfs_file_compare_values(data1, data2,
>   				      true, IGNORE_CASE, vol->upcase, vol->upcase_len);
>   	if (!rc)
> diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
> index f80cd42..af792d0 100644
> --- a/fs/ntfs/index.c
> +++ b/fs/ntfs/index.c
> @@ -20,6 +20,8 @@
>   #include "index.h"
>   #include "ntfs.h"
>   #include "attrlist.h"
> +#include "object_id.h"
> +#include "reparse.h"
>   
>   /*
>    * ntfs_index_entry_inconsistent - Check the consistency of an index entry
> @@ -910,6 +912,7 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
>   	struct index_root *ir;
>   	struct index_entry *ie;
>   	struct index_block *ib = NULL;
> +	struct attr_record *a;
>   	int err = 0;
>   
>   	ntfs_debug("Entering\n");
> @@ -923,7 +926,23 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
>   	if (!ir)
>   		return -EIO;
>   
> +	a = icx->actx->attr;
> +	if (ntfs_index_root_inconsistent(ni->vol, a, ir, ni->mft_no)) {
> +		err = -EIO;
> +		ntfs_error(sb, "Index root in inode %llu is corrupt.",
> +			   (unsigned long long)ni->mft_no);
> +		goto err_out;
> +	}
> +
>   	icx->block_size = le32_to_cpu(ir->index_block_size);
> +	if (!is_power_of_2(icx->block_size) ||
> +	    icx->block_size > PAGE_SIZE) {
> +		err = -EOPNOTSUPP;
> +		ntfs_error(sb, "Invalid index block size (%u) in inode %llu.",
> +			   icx->block_size,
> +			   (unsigned long long)ni->mft_no);
> +		goto err_out;
> +	}
>   	if (icx->block_size < NTFS_BLOCK_SIZE) {
>   		err = -EINVAL;
>   		ntfs_error(sb,
> @@ -932,6 +951,35 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
>   		goto err_out;
>   	}
>   
> +	if (icx->name_len == 4 &&
> +	    !memcmp(icx->name, I30, 4 * sizeof(__le16)) &&
> +	    (ir->type != AT_FILE_NAME ||
> +	     ir->collation_rule != COLLATION_FILE_NAME)) {
> +		err = -EIO;
> +		ntfs_error(sb, "Invalid $I30 index root in inode %llu.",
> +			   (unsigned long long)ni->mft_no);
> +		goto err_out;
> +	}
> +	if (icx->name_len == 2 &&
> +	    (!memcmp(icx->name, reparse_index_name, 2 * sizeof(__le16)) ||
> +	     !memcmp(icx->name, objid_index_name, 2 * sizeof(__le16))) &&
> +	    (ir->type || ir->collation_rule != COLLATION_NTOFS_ULONGS)) {
> +		err = -EIO;
> +		ntfs_error(sb, "Invalid view index root in inode %llu.",
> +			   (unsigned long long)ni->mft_no);
> +		goto err_out;
> +	}
> +
> +	if (ntfs_index_entries_inconsistent(ni->vol, &ir->index,
> +					    icx->block_size,
> +					    ir->collation_rule,
> +					    ni->mft_no)) {
> +		err = -EIO;
> +		ntfs_error(sb, "Index entries in inode %llu are corrupt.",
> +			   (unsigned long long)ni->mft_no);
> +		goto err_out;
> +	}
> +
>   	if (ni->vol->cluster_size <= icx->block_size)
>   		icx->vcn_size_bits = ni->vol->cluster_size_bits;
>   	else
> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index fb84328..09d8d75 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -1097,6 +1097,12 @@ view_index_meta:
>   				ntfs_error(vi->i_sb, "Indexed attribute is not zero.");
>   				goto unm_err_out;
>   			}
> +			if (ir->collation_rule != COLLATION_NTOFS_ULONGS) {
> +				ntfs_error(vi->i_sb,
> +					   "View index has invalid collation rule.");
> +				err = -EIO;
> +				goto unm_err_out;
> +			}
>   		} else {
>   			if (ir->type != AT_FILE_NAME) {
>   				ntfs_error(vi->i_sb, "Indexed attribute is not $FILE_NAME.");
> @@ -1196,16 +1202,21 @@ view_index_meta:
>   			 */
>   			extend_sys = ntfs_is_extended_system_file(ctx);
>   			if (extend_sys > 0) {
> -				if (m->flags & MFT_RECORD_IS_VIEW_INDEX) {
> +				if (extend_sys == 2 || extend_sys == 3) {
> +					if (!(m->flags & MFT_RECORD_IS_VIEW_INDEX)) {
> +						ntfs_error(vi->i_sb,
> +							"View index inode is not marked as a view index.");
> +						err = -EIO;
> +						goto unm_err_out;
> +					}
>   					if (extend_sys == 2) {
>   						name = reparse_index_name;
>   						name_len = 2;
> -						goto view_index_meta;
> -					} else if (extend_sys == 3) {
> +					} else {
>   						name = objid_index_name;
>   						name_len = 2;
> -						goto view_index_meta;
>   					}
> +					goto view_index_meta;
>   				}
>   				goto no_data_attr_special_case;
>   			}
> @@ -1739,6 +1750,24 @@ static int ntfs_read_locked_index_inode(struct inode *base_vi, struct inode *vi)
>   		goto unm_err_out;
>   	}
>   
> +	if (ni->name_len == 4 &&
> +	    !memcmp(ni->name, I30, 4 * sizeof(__le16))) {
> +		if (ir->type != AT_FILE_NAME ||
> +		    ir->collation_rule != COLLATION_FILE_NAME) {
> +			ntfs_error(vi->i_sb,
> +				   "$I30 index root has invalid type or collation rule.");
> +			goto unm_err_out;
> +		}
> +	} else if (ni->name_len == 2 &&
> +		   (!memcmp(ni->name, reparse_index_name, 2 * sizeof(__le16)) ||
> +		    !memcmp(ni->name, objid_index_name, 2 * sizeof(__le16)))) {
> +		if (ir->type || ir->collation_rule != COLLATION_NTOFS_ULONGS) {
> +			ntfs_error(vi->i_sb,
> +				   "View index root has invalid type or collation rule.");
> +			goto unm_err_out;
> +		}
> +	}
> +
>   	ni->itype.index.collation_rule = ir->collation_rule;
>   	ntfs_debug("Index collation rule is 0x%x.",
>   			le32_to_cpu(ir->collation_rule));
> @@ -2858,7 +2887,9 @@ int ntfs_inode_sync_filename(struct ntfs_inode *ni)
>   			continue;
>   		}
>   
> -		err = ntfs_index_lookup(fn, sizeof(struct file_name_attr), ictx);
> +		err = ntfs_index_lookup(fn,
> +				le32_to_cpu(ctx->attr->data.resident.value_length),
> +				ictx);
>   		if (err) {
>   			ntfs_debug("Index lookup failed, inode %llu",
>   					index_ni->mft_no);
> diff --git a/fs/ntfs/object_id.c b/fs/ntfs/object_id.c
> index 89002c3..bc2e44f 100644
> --- a/fs/ntfs/object_id.c
> +++ b/fs/ntfs/object_id.c
> @@ -79,6 +79,15 @@ static struct ntfs_index_context *open_object_id_index(struct ntfs_volume *vol)
>   	if (IS_ERR(vi))
>   		goto put_dir_vi;
>   
> +	if (NTFS_I(vi)->type != AT_INDEX_ROOT ||
> +	    NTFS_I(vi)->name != objid_index_name ||
> +	    NTFS_I(vi)->name_len != 2 ||
> +	    NTFS_I(vi)->itype.index.collation_rule != COLLATION_NTOFS_ULONGS) {
> +		ntfs_error(vol->sb, "$ObjId inode is not a valid view index.");
> +		iput(vi);
> +		goto put_dir_vi;
> +	}
> +
>   	xo = ntfs_index_ctx_get(NTFS_I(vi), objid_index_name, 2);
>   	if (!xo)
>   		iput(vi);
> diff --git a/fs/ntfs/reparse.c b/fs/ntfs/reparse.c
> index 2a64802..e64b801 100644
> --- a/fs/ntfs/reparse.c
> +++ b/fs/ntfs/reparse.c
> @@ -648,6 +648,15 @@ static struct ntfs_index_context *open_reparse_index(struct ntfs_volume *vol)
>   	if (IS_ERR(vi))
>   		goto put_dir_vi;
>   
> +	if (NTFS_I(vi)->type != AT_INDEX_ROOT ||
> +	    NTFS_I(vi)->name != reparse_index_name ||
> +	    NTFS_I(vi)->name_len != 2 ||
> +	    NTFS_I(vi)->itype.index.collation_rule != COLLATION_NTOFS_ULONGS) {
> +		ntfs_error(vol->sb, "$Reparse inode is not a valid view index.");
> +		iput(vi);
> +		goto put_dir_vi;
> +	}
> +
>   	xr = ntfs_index_ctx_get(NTFS_I(vi), reparse_index_name, 2);
>   	if (!xr)
>   		iput(vi);

Hi Ruofan,
    Thanks for the patch.
    I ran v3 on top of current ntfs-next. With a $Reparse index that uses
COLLATION_FILE_NAME, removing a symlink reaches ntfs_collate() with the
12-byte reparse_index_key as the lookup key on the current code. With
the patch the inode is rejected when it is loaded, and also by
open_reparse_index() when the record has an unnamed $DATA attribute. On
a mkfs.ntfs volume symlinks, a 500-file directory and the $I30 file name
updates behave as before, with and without KASAN.
    Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>

