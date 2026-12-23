Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798000476;
	b=IN9owtFzIIU5TpGy4x9HiTINdgu/LfeKSIZWigaDptrBGZxWjJBNh59eTHC7KL01JAL3
	 HzwT/4gCVHUouQDxRBMp3C99yDiSKZg2XIazsimPEl8ln+WLT9UJaKAHR8c3rlLUpVhHA
	 cMIuS08XigNuHRxr5ht2vEwuFcG5sRGIARRxeVNwBciENWN0j2TCjxRdSYedu/Zou3kPn
	 UviKcmV/k9xIYb+jAUYKgqJA8S/mrFFaG+dGDDnkp5XHCZiuyL9qpGUxqR2fI3MrKhC4A
	 opWdnE6yUWhe1yWHyztRS0It+g3uLsZjx3PV+uJqtZgoIHTvIw8ngRuLFohERYSVpTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000476;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=SGqInI/Guq+iHPffboWc2bRtP5lhqvyxor3urYDxHZk=;
	b=B9gkQ+bMSO3BdLpjTkDfpcfsdkt/C5RwxXQxgeVmW+zY59g6o6PrvP+rxl2P4S86DzB9
	 fyPQ/UiPIWMdToPLGoxRlfW5c7ISnzasjnqFt1XitjWt0O+61sFojvabKlfF+fLFfp8Po
	 00Vx+6jRtjA/BlbW7jLXyIPIVB6lVlT4G0IbPHtf3NzE+5hSzpb8CQqj3ruEMdr4fE2s/
	 QqX/mXmyCVEZ+YqyUX9Z3kDKyLXm4QNmfYhBp2ak/C6MSgWdPXdxMz4+iMFbB7kmZ/T5c
	 +drCdRnaFUg/aibu0m4iT0Mw8+Xy7yG6kZ0oKQ+ZSblAJ/tODQRmIqkL1VtosDRfmyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=iPd0L7Lq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.25
Received: from SY2PR01CU004.outbound.protection.outlook.com (mail-australiaeastazolkn19011025.outbound.protection.outlook.com [52.103.72.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D62606A31A;
	Wed, 23 Dec 2026 04:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=iPd0L7Lq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F1eRKDyB7/9gf2QyqDDqnJfD/lw6HVm6/iey4wbk78grQI6B7jV8/xxYwlEAozJK3mSp5oNwHKoUG0+MAErwbF3Yy9RySqU+9GG3Wvph9v2TLNm3SMtOwZ0j1Xyg2B7e+nW6pwkdhMRqYe5eMR4XuzdJHg43QrGid8y8NpoPX5JV8+8JX6B0sKAawjfnTxMOemzKpGOOChmiIg0xhjCrUl7U/Waxom/qLLzH9j5Ki6nqy0+9JBKap3pfbqaUkOh5MUOWNZBBWLfW4Vsx1WVRA3qAuSu78/gSGhebtiiiOX4DIkA+POMijETFPCSwN+ptpJevhDilQdWAi1Kv3lVTsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SGqInI/Guq+iHPffboWc2bRtP5lhqvyxor3urYDxHZk=;
 b=jAfnTrECD55/MEzuqZ29wZvMBAGw7HVWSMnlsP4e+lu/z4+j3mkFq0brw7jdCyJqavwTypHlNk0eKOTvnlddYh9/gQQtF/cpWfOT/a4pYo7U0Z0Vhu7ocqYx1F8fmAHstLafZL9QHgz2KUhZmG/J/+KoL095QEc/x+LaRymNlBXcmRqJDRPwq4lAKVYkewmrWZ54hzcxz2lioUQELco3b3iYOeoZ7lmCtjts7I1Z2kjEw7p5h/IbAXq4dmOuoU8x3Nx95zcFckQG2CA79UhByxCVHrfvuYr+7uXyp4RQINFJ4wgJdDPLkoRBogl+ICPmIRlY2UDReof0Lc614NUFYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SGqInI/Guq+iHPffboWc2bRtP5lhqvyxor3urYDxHZk=;
 b=iPd0L7Lq6KiD0UkBZZHjdmNhGsLpxGNycNuItBBwJxI9j3wKP6sPfc1IUeE9HFPs5SL0XoTS/otbL02+AAPbxhY4RDtsxKqa4dOwIIOeKyTah15QlRuP6Zhnj131iUAFcDgPkW7gFIV8r35v/90dxGjXuP1TqIvyBa9744PHwPekKNx0h80vF1reBiAeE0mFRXgzsCW9OiW2os3unolw0SGCDFbLwbA42GBxP06gNNuenmsQgjf17CyRX4zwsqlAjl94j/acfTv89TFDCq+y6jciSf8JaxqBT6hxDtQfPN2aq29bzCGB2U9dCO4PUGiqsjX7shecv69qJi494R+Jkw==
Received: from SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:281::20)
 by ME0P300MB0684.AUSP300.PROD.OUTLOOK.COM (2603:10c6:220:22c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 04:34:32 +0000
Received: from SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM
 ([fe80::3ebf:7be5:cf76:5af0]) by SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM
 ([fe80::3ebf:7be5:cf76:5af0%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 04:34:31 +0000
From: Lei Yang <yanglei_fage@hotmail.com>
To: Shuah Khan <shuah@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/empty_mntns: fix child exit race in setns() test
Date: Wed, 23 Dec 2026 12:34:24 +0800
Message-ID:
 <SY0P300MB0964E288674B13026AF44309E427A@SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.43.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0002.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::11) To SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:281::20)
X-Microsoft-Original-Message-ID:
 <20261223043424.947682-1-yanglei_fage@hotmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY0P300MB0964:EE_|ME0P300MB0684:EE_
X-MS-Office365-Filtering-Correlation-Id: d8850d74-14ba-4890-2698-08df60ae09dc
X-MS-Exchange-SLBlob-MailProps:
	Vs63Iqe4sQkGaLwEdeYxLY7yqos8lGqV1cO5Xtg2mq8P1P8K2MSDE07ycsvzAKmMlW5kX+Wvq2xalgpSsi/8degU0BVTLeoesfkr2p1TTBKXqHrdQH+mXBAbeXOVeB1DmZGUwhpcJxHeaCv7oaAzEENadhsDB0YDdTuXl23+m19CtMTVPn5LmINmlvQgmhilJiXZOg9hvALgY76sFrV6zKz6tlv7+HUtEZY+TI/4ytH3TS4/R394Ccf1mq7b/+IjF/JAZjINlIm3M0I92jgFs+BrKDCWfG0sisSWPiCprJe5jW428r4l8AJR/+xppSUSg9pmAJtVWNqBH8oMOhH4WPpjYWgOiIUL9Ke2a7ki7Jb1JM6E7WtYz7Xjpl9AeN+gx3ksPrCbU0PTNcu5ZdJupfG1Bh33YUcViI4yMJGLf2dSB75EngJcjNNxq3Z6VcbrjnISfwpxuvCYjlIKCKgXaXg9dmAyCzQrgoRUyK/qRS4/XesJfogJGoDkVbKEHEu4XUdzcQA6uAvVmtNn3CDYFF1J4nCqfg4JAt2y0UiiRJxZ1TbOFx+CrPLv25lt+DdyRRmRcCEsLwvuA/DX4eHddbryr2J4+TBGztcuO2BIdVsN6mNv4QkjKfYxX74Nqc5qzVZTp57uicvnE8ejrFT1ocu9pDZfNHXvZVxtuPR/0XotKZuxmUfN++g/k80MPBvtph38REQ0IZ6DTAQaky8xO8hFcGw/rqoIpiO5b2Crh0Q=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|6090799003|15080799012|260925184616899003|25031999004|23021999003|55001999006|24021099003|5062599005|25010399006|5072599009|39105399006|20031999006|24071999003|19110799012|4140399003|8060799015|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?enFXVzkyNXA5aW5zVUR6cnVvZ0Foa1B5ZE4rVG1pbkpoc0VjTFNUb3NHaldC?=
 =?utf-8?B?V0hvOFExMU4xaTZvaXdtSnNaS3lkdHB3K2VBOVhoMUdKUkFEVFRyS0U2S00y?=
 =?utf-8?B?OWRTVGJ4cmpralpFUFliRE13YmJaNUZ0a3A2RnJNRVk3cHpiUUtkOGF4U3VF?=
 =?utf-8?B?alJjSFRRUDl5b1l5dFpNZnVZdmFvbTJ4STJ0b0E0QlZtVWtmRkhHc25LZkVx?=
 =?utf-8?B?MmNUSWxaQXdiMTh1c1c3c3RBdmdBQU1za3VpcWR2SVpHeW1vU2xzZXJYMDR1?=
 =?utf-8?B?TUhLUFFtQTY4L05Pc21NWm1vVGh1U0VEODI0TG9pM2FiWXhsS1RQekFWUXlG?=
 =?utf-8?B?REFES1JDTHNNT2NIMWtRZ3lIanNQeFdNWDdHaHkyQTlsNytpWUd4eDFGaEs5?=
 =?utf-8?B?VTJ0NWtGNVBYamRGTW5lZ3VXQnl0Y3lBalZGN3BXcUYyaG5yZFhhK1ljSXRK?=
 =?utf-8?B?SWZqdDh1ZjBVWUVNN3UrenVzbTNTM1FNaFNpanZJbnFUZ09NU2tyK3d0TVR6?=
 =?utf-8?B?ME9BbUdTTVBpSTFvRlpQSVJWMFVXNE9EWDVFWmMrYlA3TzczemxhaWcyWEJt?=
 =?utf-8?B?ZitxK0NxKzhlOU5uTFRKb2xRNUJxU2UvYlI1NEJoUUQ1Tld5dzBwZGp1bWdI?=
 =?utf-8?B?Skp2eFNIWlB0d0FJRWxZdDIwWTFuNjVPRWpZV0dWUFdJN3pSei9peTNLc25u?=
 =?utf-8?B?ZDdiYko2ME45WXZRVzd4a0ZlY0t2UWN1VEdZOWNTMWxsMkRsN2tRT1lONngr?=
 =?utf-8?B?bzM2UUxJWFRuT0Y2ckgycSt3b05mcTN2TlErU0pINExjVjVBNy9OQ25HQXV3?=
 =?utf-8?B?OXpDb3h5UGRWbWsxanNwazQydCs4VmJOQ3M1V1gzakFZajlWZTRuQ3RmN1VQ?=
 =?utf-8?B?NndYZVprL1VWb2kxTEpVVU1palQ4STI1M0FWaWlPNjA4V1V0YjBHWW5QcXZX?=
 =?utf-8?B?Q0tDemcrUTJZcEQvM3V6WllVeU1DcU5vdXZuMXNGWEgzeUNLMmJIUUFLVktD?=
 =?utf-8?B?MStkMmN3SWpkckY2c2pQak5VKzVubmdiMGNnNDlrT1pod0Qvd1R3SnhkUHRh?=
 =?utf-8?B?U1J1Q0p4R0pYdXAyU3FmNXc1Y1Z6d0cvSUZCYjIwL1VkNGtvY0JlSkdNTDdh?=
 =?utf-8?B?U2lod1F1bU9rdXlMampQcjhQUWhiSWM1K0FWUENQZy9RM1M4SDgrMUVwWWwz?=
 =?utf-8?B?UWVXOHdVWll2MXc4V3VaSWpnRXN6ZGVNNXBXenV4MzdGWDV0c0NuLzBIQnZG?=
 =?utf-8?B?WnQ3MnFHcXhxcVFWN2ZWdHVVSGJTVnZEOHRsaXlRY1VrS0RJYVpqQjdQS0VO?=
 =?utf-8?B?b3AwQTVhTGNQTlNDT3ZpWTQyd0pqY3BDVUhPbVVGMzZBOGY2MEhoUGZXc0tt?=
 =?utf-8?B?UEs4VHIrelFjdUtXTmFseThHNklTQ3RsS0hubVJmQ2hQRU9vQlpTQ2tWSTdv?=
 =?utf-8?B?dTRBeXk4cjNnS1RtUGNRZmJ3emZqemZWMENmS3M2aE1GOVJNOUdWY0s4MW1B?=
 =?utf-8?Q?4TkWBNt5TK2JbJu9vXr3DxL9uln?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y2VnV1c2ZFZyRVV0NUhnS0NwMXZCSmNhZzB3blJWcVIrWWVIbFZtQm1vVTBX?=
 =?utf-8?B?SGlkcUEvWVdXUm9MZDV0VGJjZklCMEVKbEpzQS9ZYUl0ZStRTHRpQjhtVWNQ?=
 =?utf-8?B?dm9zTlFCZkxxRExaNnRZUStJK25iTlB1YkE0S0RUc0N1Sk9YazNoWVg4Z2p5?=
 =?utf-8?B?T05HSUxOcDhCQ0wrOWZUWld3QnNMN24yTFkyQTBabjhDcWtYUlh4aVFva2kx?=
 =?utf-8?B?NHljYVRSVHVLSkxpYjIySlEyUEFNM2dqVVN0QmZiU2lFRDBGOW85NGJGQWJt?=
 =?utf-8?B?bGJoNy92YTREaWxPMUx5dTFrYWh2V1I4MHdtR1BxTlp6VGNxZ1V0eXNpd0N2?=
 =?utf-8?B?cXBpWGtQQ0liRWk3M0xtYkJueXFOcTRkbFJnOUJKdUM4MmJLL1hYeHNvNStB?=
 =?utf-8?B?RC9lZ1JIZzhJME1lbFgzWmZEak16anpWTkE0a1JVVU5EQmpOaUt0QU1qK2dG?=
 =?utf-8?B?Tk5yY3FuY0gxa1N4eUl2Z1BQc0o5cVRNcXlXRUJ3MkxreTk1UFd4b2JoU2NE?=
 =?utf-8?B?VXBBU3JjUkFaZ3BQSmY2MWE5RWNtZzZBdFZtVFpzUU9PcTFyaVhueVd2L2tD?=
 =?utf-8?B?c3R1U1BkSzRFcHhXVXE3Y1ExSnBPdFIvNW9aekdvSDFUaEMvOWZzYk4wMnVB?=
 =?utf-8?B?eHpZODZTaW84UmRhNWtFRi92U2RTT2x4TWpoOUNvRER1Z0x1VE5TUWZpdFl5?=
 =?utf-8?B?R3BQcW1qWDFFdWVnN1pKTDhscU1yQWJRVmhjUVBKeHVoQjM4Y0ZOTWYvM095?=
 =?utf-8?B?YU45c2dCNFJ5WmFNbU1iMUhoanRsMmo1RlZxTUovTUMxalM4V0h0REEwdCtW?=
 =?utf-8?B?VWp4WlR5eW5yVFA3ZnRXenUvZGIxR25qVlBKZzlsTVV0NUJKZnFjQVkyRitU?=
 =?utf-8?B?T1VNb2orVml6aXR2UE84eVBhL05aeU4xUUV0NGFocDhPbmE4ZzljbzMxLzUw?=
 =?utf-8?B?aVl2QUdqUmROdkNienVPckxYNG12ektNMHk2bFRlTmtvMkJWZ0R4UllGamFQ?=
 =?utf-8?B?d0dhR1hINXFlRnFYSVZ3akY4SFJBMGZIWCtvRzE1TnNjdmptV2hGUGVxTXFQ?=
 =?utf-8?B?U0ZYc0RmSWhLNFMrczNQTlhXU0x1N05RNllYZEZYY0tNZDdLWVZYTVhRcS9R?=
 =?utf-8?B?REhjTksxSys4a0svam9kdUJOdHF6V2I0Zm0rZVNZaHpVcXFuNzNXd3QxMXQ1?=
 =?utf-8?B?SHFxR2hydjl4emd5dmdKN1hPOXZ2ZXlxWktqSXhpTzZaUjdBVGJ5SHlqVlIr?=
 =?utf-8?B?ZmxLQk16QjVGb05hazZQWlVkTCtWYTdJY3pwN0g4aktpWU1nOGhVODQrTFAz?=
 =?utf-8?B?NjI4U3ZlUTVFeWR5OHZuVHM0R3Nrek5aeG5nZE13KzI4UnhaeldLUnc1TjJQ?=
 =?utf-8?B?aWhwSVo5WEtyU2tUUDNnSU1SNzBlUGVOOGlqV2RHR2Vsa0RkRUNZamRyZncy?=
 =?utf-8?B?NHhvRms0NU5IYk4wcHlDODdOa1lnQUVrbk9iY2NXeUoxWS83N1lZY0NxVllh?=
 =?utf-8?B?aStZMlFkZXJTdlpzUkRkeHRkNHBjM1NsWDkrMEcxT05yOGtJZENGU21jbW13?=
 =?utf-8?B?cFdQcUFTTlFja3FxcHpJSkZrbFhmZG1NWGttNHJ0TXdnWnROTHdlMHdtRFU0?=
 =?utf-8?B?VkUyRFd6dDVJQ0gxUlhTVGYzcC8rU2RzdHUxNnNNTER0Sk5BYW1nL1g1aUVU?=
 =?utf-8?B?N2t2YWluNFFkbG9EY3ppdnNTVEE5Unc2NTFvMjJVQk1jblZtQkVzZEJCQmdQ?=
 =?utf-8?B?eGd2WXJDdVBqbU5ZTzAwZW9nS3dqS00wOGsxUEoyUGdqUW1lVzU4VlExcFgr?=
 =?utf-8?B?UzYrcW5KRUlEZlZPSTFMN3BvZmZNSHF1OFNiMjk3RVloREJQQUZPbzdLK1p2?=
 =?utf-8?B?S2xiZEtydS8vWGxpNWFMOGR0U0hIdjFabktYZThTYVA4WHc9PQ==?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-4606f.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: d8850d74-14ba-4890-2698-08df60ae09dc
X-MS-Exchange-CrossTenant-AuthSource: SY0P300MB0964.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 04:34:31.8297
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ME0P300MB0684

Reading the pipe's write end fails with EBADF, letting the child exit
before the parent opens /proc/<pid>/ns/mnt. Since clone3() creates
the namespace before returning, replace the readiness byte with a wait
for EOF on the read end.

Fixes: 5b8ffd63fbd9 ("selftests/filesystems: add clone3 tests for empty mount namespaces")
Signed-off-by: Lei Yang <yanglei_fage@hotmail.com>
---
On x86-64 QEMU with four CPUs, setns_into_child_mntns failed 225/800
times before the change and 0/800 after. Adding a 20 ms delay before
open() for testing reproduced the failure 80/80 times before and
0/80 after. Another 800 runs passed with one CPU after the change.
The full binary still fails the unrelated unknown_flags_rejected test.

I asked Codex to find and reproduce a kselftest failure. It identified
the pipe error, drafted the fix and message, and ran the QEMU tests.
I also asked Antigravity to review the fix and the test results.

diff --git a/tools/testing/selftests/filesystems/empty_mntns/clone3_empty_mntns_test.c b/tools/testing/selftests/filesystems/empty_mntns/clone3_empty_mntns_test.c
index e0ca10f84d86..e8ed10bf87cd 100644
--- a/tools/testing/selftests/filesystems/empty_mntns/clone3_empty_mntns_test.c
+++ b/tools/testing/selftests/filesystems/empty_mntns/clone3_empty_mntns_test.c
@@ -804,27 +804,17 @@ TEST_F(clone3_empty_mntns, setns_into_child_mntns)
 			_exit(3);
 
 		if (inner == 0) {
-			/* Signal parent we're ready. */
-			close(pipe_fd[0]);
-			if (write(pipe_fd[1], "r", 1) != 1)
-				_exit(1);
+			ssize_t ret;
 
-			/*
-			 * Wait for parent to finish.  Reading from our
-			 * write end will block until the parent closes
-			 * its read end, giving us an implicit barrier.
-			 */
-			if (read(pipe_fd[1], &c, 1) < 0)
-				;
+			/* Wait for the parent to close the write end. */
 			close(pipe_fd[1]);
-			_exit(0);
+			do {
+				ret = read(pipe_fd[0], &c, 1);
+			} while (ret < 0 && errno == EINTR);
+			_exit(ret == 0 ? 0 : 4);
 		}
 
-		close(pipe_fd[1]);
-
-		/* Wait for child to be ready. */
-		if (read(pipe_fd[0], &c, 1) != 1)
-			_exit(4);
+		close(pipe_fd[0]);
 
 		/* Open child's mount namespace. */
 		{
@@ -846,7 +836,7 @@ TEST_F(clone3_empty_mntns, setns_into_child_mntns)
 		if (count_mounts() != 1)
 			_exit(7);
 
-		close(pipe_fd[0]);
+		close(pipe_fd[1]);
 		_exit(wait_for_pid(inner));
 	}
 

