Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027155;
	b=wsdqbwG7ybRBF1uAvTDwaRvPe9g47pO7hzWJAWQtrNWxpcAF97GoIYnvfbfL/+r4naRe
	 V/FDEAkropWOC6mtbHrvBTmMYMreFh4D9dOcS5/U+mvj7GZ5smKxYw9DIX9vqb7A78ws9
	 tM7s55XTJCGZb3bQh+dXDVc2KQAh1nji+WhFa4IJHQnrGcdCcRVEDozI7MXMgaa/AxP1h
	 HCIFxLwUTZMnJVkUdGdwd8cpL1Z6q/wt3nxacW/y1FOObCnQjmpoE+79ZMeFLD3Wu3s7t
	 vehDGVEUtWTDxt20ZLVWkXEKAK37Z5C4ZC2JnYOggixCGJGnumrxgDQQhCVRNbqE02A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027155;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=w4CjenfW6rGZkxGbAOG/hfKoKXYE2W8qJWbsS4g/HjM=;
	b=kfuwCrQEZ9hgsShJEyMi6RzQIsDLcisWg7FYMiI4ygwTG+qG+yYX6EgmJI2WjnA0D0io
	 RJoYH8zgPP9YhPyfoSdROIjx8xQ6IWiE81tJ/Q4UM603Ujir71HF12azPGrNXUFcz0Yml
	 5DBvRVUcNATXNZnxRDYFnmtL8tyOXwtw/eKg4EDl1bRhE2ct4ugFqpGWjTHrz/7g/2swj
	 0ig8GAn3VvoyZmJFbrleHdvgC2OVPMj3hPW5glTRI5YVz0ZeeiwVWpYEpnfRhjLCItFU6
	 9b73DH50cGo3HKLMB+hYxLKvEksAd/HShv3hQMMZZPjPFCjNjRZ2xQiAEcZD68KDv1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PwLnr+I8;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=f7SMgzd5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672A1606A320
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 08:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672A1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PwLnr+I8;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=f7SMgzd5
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796027163; x=1827563163;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=S1a7j7gG8lYXp7zJHBj99CPjRz4bJVbg18XmcLhkVyM=;
  b=PwLnr+I8O1/Y8/h3tbxOQyA/LUnG4VlOgzIxA0vBMandqS7dyM953LPB
   vrNbfx06E4vaMUwr1sif4gaihZ5B3Wx1TtsjotJrAU+rPGxFwbm2n5FKj
   b5n6vqER+ZrwnvreUpbOqcq63rvZT4hee6CvDC9LYlsm6aKNnGng74btF
   ZnGecNpfkzgMQ/+Ea46yS0v0nlldiowNyw4MJjHLS37t8i28XHUgnHMVy
   ZOgl/jlNJz1AdPAF56mCHlFDadYfCBj78qRT2QiGL+UWrDzRRJhkBmsLq
   c9uj19fTARjNEA6MWL/gsYg4JCDAgNC7XQKw+D0yAS9ExjcnhngwEA+AB
   Q==;
X-CSE-ConnectionGUID: hfhv4hh1TNiQZeKWZh3mgA==
X-CSE-MsgGUID: Cf73sp1rQ2aCtbdsNWOJJQ==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="161106580"
Received: from mail-eastus2azon11010005.outbound.protection.outlook.com (HELO BN1PR04CU002.outbound.protection.outlook.com) ([52.101.56.5])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 16:25:56 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B+/GVay/yFCSUt8NH5ga8y7U8p5PB0rHh3hVdYUsssCQghDXRhaMkCk22nZtIYKitFN/ua+K+2fktc4ltkmdYOzjaH/oCQUg7Unuk2+gwGSrwHbENZCqxrCNimwH6pj/92Tr3rKuxdSWfi3oBwxEsjqAmiAzeIm5dOM3ihtkMV7n+A0E2qVgShcXdA6F1VAVGIVxdoyXPvBKqvoIX48yo5stDl45j61UkcLjTFci3z+Ep20qgUEmIJhmr7Q6QTCiXmuBu1WoNupgBIElhiEn8lJa/rILpE4yqN/p/JnXqZZeGjmOaX6qKbu1W6NCSkjeq6HcFxPcJQF2rA3kYcbv6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w4CjenfW6rGZkxGbAOG/hfKoKXYE2W8qJWbsS4g/HjM=;
 b=msXmseE2ehO5Z8BAmmyIob28nhU64Yz3+/bLKsxXehffVc/wGi3/P2GWiLVta6znuijZi4w+UQRCVsdZEketNY66L18aZdvVTpNdLQFmjr1/au5wrM+d4hg58hVR00JVHqOMjf/SJZ5M7MnVytyxRVq1uT+UQbXkgP7XURQAloSbNkE6RYg7bbqsCeCEkamOm8B767ifK7L9kT7LFavF6qL3xZdZNt0GqwGUAjyJyZ3J99FRNT8WOreznJyuedlQj12JS7+9wHF68cg5zx6ENd2wjII76ZEcUbZx1qZT6c6ZTTjmIr8JOAIYmWrFqYEsAGL+8rUjx/N6y8dxGNoMzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w4CjenfW6rGZkxGbAOG/hfKoKXYE2W8qJWbsS4g/HjM=;
 b=f7SMgzd5Dwc13H1lZY1qtZDFxNurttSdPDg+uYQhJzrbZz17ta7TbOGGXPxveJduklEWsfVR23oe2IAexbUvrU7EqcPEZJyyZnLk9HvRsm2m/DJton9w/avUqQbViOUGMjV3MP5FSO0aar6wh75CEoJl6KhcQoxg0VEmmi+xvdg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by CH6PR04MB993913.namprd04.prod.outlook.com (2603:10b6:610:384::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:25:45 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:25:44 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	linux-fsdevel@vger.kernel.org,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH] zonefs: set filesystem UUID in super block
Date: Mon, 30 Nov 2026 09:25:29 +0100
Message-ID: <20261130082529.1275508-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0154.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b3::11) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|CH6PR04MB993913:EE_
X-MS-Office365-Filtering-Correlation-Id: e71c87b0-f0bf-4bcc-3700-08df4ebb8716
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|19092799006|376014|23010399003|366016|18002099003|10067099003|56012099006|11063799006|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	XEgVJZ9CYTmy+/dfApj7p9e2C9MW5dT4Y3pvmieInjbOZLa1mNgwdoWYC+bT9muip5/mf1uZTxBfdpYpjb+TqK+FMFq9bBwGKqT6sjdT75866J+qc4Nopdyh+JkE5v3VpJeCKo5t2U+RwA63lkMTRZNmuwa7L2Hp4Gu0+Rxq+cLCYxLa1OC3wmv9MNGF04cqNW1JMLaYjn9LXK/+lz5QPp2e4DLjRnPrdBbHFO8YxAW7dyOLVKJJlZr9FbJLRfyUt0YP+r+6mv9DClVLtzfwnrW2xRrC5Dxm2YnpN3USU7ztXSC7BFr2qWaza/PFLeUhAhaSTdFFAODRIZZHwENafIyELxoS/HCd4Uf02SjVfJdLSNv6wPnqfGYAv32Z6yESrWgVH+8R9o1x6kmIrY4pC41M8duQSWvebza++acvPuMP9TvKheK4dgoIeJBwsOhwNPUNPQj67LTrFshMOgrXnWBP9VpN0xFwdnrOgxVWwlw+LM6sOtGwcKb9usrS8p4V9ivWtpWXu/ppgzFkgmnlD2iYsdN6Azksuy2zAQM9CehylBs55FbuG5K4VyCStuHZ4mvLmc/QxOzKRYRl3U4XOp0C7k0q1zcUfAcltGhMijuH94RusGV5LgC/IdcZ9L2TbTEV7mqK5FTBGohwka0A9sDEtMMcwU9G+l4JMOqHWOw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(19092799006)(376014)(23010399003)(366016)(18002099003)(10067099003)(56012099006)(11063799006)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?RwnQheDIFh+7thUS6rVKNDKLJlTqtMn4GLq69pPNuf8iz0Nsx0pXX8YJU+Pz?=
 =?us-ascii?Q?RA+DOOYyNazZ7UYq9TIEuevcA0qcRIzA7FVQN/YkI/XapSKY2ztB4W+954Sb?=
 =?us-ascii?Q?jsMUkTFCmRE7q8J/+m7eC7yTdt9wVBevGXS73KdnvL/4DxQVV+ttkepVqsc0?=
 =?us-ascii?Q?D4MQ+yEPmnnB7UPJJpktJBFX45BwFXqjv59SZFrkamGsSQD4OkTqkcCxgreN?=
 =?us-ascii?Q?b/E6HmESItuA3bq7eHdVT0RtqyBPE9ZOJGehANrc98QpmiuZKW5FP3rXFJOV?=
 =?us-ascii?Q?cozSmOQW3ZAz7OXhyrxQJD7ZZgmQCQaN2UJLswR/KzanXZw72wWUWyp1t9O4?=
 =?us-ascii?Q?a7GZmtLpq31D/HsZLhLiNN4tQ0RBtc+IRILggcO0WfbDKswLwEFTWCq4pQ28?=
 =?us-ascii?Q?+COhmSrrfMjHU1KnbP3GuEcRr29wiXvhB0Jh6IqxI0awJKbMbzunjDGkReh4?=
 =?us-ascii?Q?lEuEunNim74bKrhjM5K2EziqLb2qn/trqVYtJ4wxGpJtKd+QObfrgR5Pm4Pj?=
 =?us-ascii?Q?LwmKBwMONT3Eaj1EqfK4lMa45G+690sdgVOdVAYgM/yO71Bzmp8p7QSoOwhT?=
 =?us-ascii?Q?709Xd/cNqzN5LHILMDnR/f9j2jG6xyVQdYrdX//M3hHhRPt6LQFwwFPeALfW?=
 =?us-ascii?Q?trwpLh3MOdmE1C+Mxhz5c4YPo7lAdB3sv6CviqsqiDVR01oAYxlo+OBgFxQl?=
 =?us-ascii?Q?xy1ixctmcQYeA0dgvpVQRX1C9EFDXKia3zPz4w3GMSwtK0+2NojRwFEZnJ+B?=
 =?us-ascii?Q?tGSI67nTy5lNZpDE3hwLtOBtnAhehxAuT7KUGkdMLrd7JACzhXWGvNc1tDts?=
 =?us-ascii?Q?OSunQaPFbJ5aQVvefdjMbYn+COBF2dWBP+XWoSjCJKLUsWcd91hNM64IopY3?=
 =?us-ascii?Q?39XaKZBTQQj412OvYe/23bCtS0DRzdS1x/ZJ3NifT51kzZek1SfngbACNW5z?=
 =?us-ascii?Q?G3tlxMhycLwDHS8sLRCRn6c1CXI1+/dVqOJL3ayCCh7Q3RQnHVp58M3yOfyo?=
 =?us-ascii?Q?Roz0rq8Qc6syYO0Iy71JXUSh2tipkKveLW3/82jxM2dpOYcwVd9fWddwyUNc?=
 =?us-ascii?Q?6bZg9gbuQq4AKHkK4GW6AsrRNLr3Az+I61UCf3PjtpulYkOiSCcjY3CbXhM8?=
 =?us-ascii?Q?iWX7/jCPKewh/8Khlpl/kk14wpY07G7nKkd18GvDT9vEIbYxkC4DUDUo4Bea?=
 =?us-ascii?Q?wu0kQMtVreqd9Rj+imWtF+Tj1PkqoDsedNiIAm6iJ3uED3i6rGiTTI9Eme8O?=
 =?us-ascii?Q?irqeX8jgdVUXpRrXpr/0bM619cJLOqSDP94pZoJXPUx0QLI17Xxfj+A52UmN?=
 =?us-ascii?Q?x+P94hXn9w46Bwgw+zFMf+ffqWZpmgTL1XvIvV66Iexn+N+IOlSeI/w89jEd?=
 =?us-ascii?Q?CJXt6aIdD41utCr4LGBL38dWqNhG392OWw0748PoFnso7r38CfmCrj/csWd6?=
 =?us-ascii?Q?b28zuPAWclX23IatmnY2mJYoDqG5XldcPbc4mAVaE9OpXNAdaDdmDFpBDl8A?=
 =?us-ascii?Q?0J0hUWaZtMcuBCR3vBo13kHhfVJN/AaZnd7c+PFIcYnZ/WOmmyPgQrGo16wy?=
 =?us-ascii?Q?b9wky49v7JOumqJwHCaWbSLlu9ec1qyFSSJkXCG7sGJdgftxOJsh5cM5aFTw?=
 =?us-ascii?Q?IMw7SbhVOyjEtcHwf/7TXvYvBQUiJawr0b7DHuapDTOPRPv1k3YwKQ2FnVz6?=
 =?us-ascii?Q?Tjr3J1OFyNA55zzGDiDdo1IVYhUtJybQNCiZ5H/ZiREsMzQxfRnvQtM+9I7J?=
 =?us-ascii?Q?vEfI94nvP0aQRJuCXESLOT5yyfZKPJKRStEXzeLBnXy9gh9fNG/V/ALdpa8p?=
X-MS-Exchange-AntiSpam-MessageData-1: O5EaKyT2f4SVbLWIPOqqPxiK1vnqWLoRDGY=
X-Exchange-RoutingPolicyChecked:
	QBFmybH4UjSoKdIK5bzPvpIielrtAG9i6pBHawRbyL7aOYlxHFFo7gujDoBKRUyhND4E3xuYiWI5M4BCFVkwhBAL8qLpuu+cIjC75Dh8jdep75Pz53OELd8IzT4EvhHOCqLHrOk6FY6qUzK3/edcjh9m4oZGl20mtMvmJsv81tg6d6aWkJ9nvPGMOwN9ZXLQaWUmsB1ZNho/znI5lzVydWKZMGs3QD2yEc58JBTeaRrf/tJ26VBF+Mbb4PmwI3Oyfgii5iwSjb5341p3stpQiKHoMMSBQShLScgkylKnwerEkw8ut9tVrFB4RQT3u+Ah4LKP4y3SoqPmy4APods6UQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	SrT/XAVA5a9XEGQaERKpPnYG5nTglaSDt0PGcnQomAZo3hiKB37zefTHMh99AwT41CzFVOvEanNLBjQMJ9wa2gKhwdxcUPD5Or02p/n7q0tHD9mYGJ8tZEs/9X9OrGTAg2lGjxtiEB5KRM9fblToEJzZcwRoznPipZ3PwiBl9DGPy7ORfwzC23gKlMKRN9yKf/+B+VXS3txp7O7rkMW4vYzn3W+f5CyDWJJdbIOj6QTDxwYeYauWnzIVvEnC9Kyqt2WZK0fzRSD9RFsFBMP6UPIwGERn9p4n/2/4MHZHbQJIjbOSJ2wz3KUFUiC8B5aENCIdOKg4OHA+JZgQcEYfNTbUgJ4/90Lq9sIYlAeBD4+bRBhq819m+/kT4k2lp10VKEYVeabfSYGDItYIdQFNU9TGVEfJz3hj3g4bMcBQ9ip3tuWVvwzldddQ8Q/cD1QBmwGp9GYthjtw5Pt3GqJywD3IR/QkOq4bQBBJnI6keaerMm1D5DmiXAwqglfYGkB8DEAMV+3HqEM2UT9tQqBwPG8jr99aB/ccs7ooDym4nzDSUCPnC2XNZgy2FxBBtXcouLhv7jANTRLyJS++d/lr85yoQQsffxcFXC5zVuyi6Kdcoz4quMZFcODc6V6L/4K7
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e71c87b0-f0bf-4bcc-3700-08df4ebb8716
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:25:44.4612
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N9Pq03GTXHLpjtDcYoT/RsoeYn++WyAiozSzaRBAi6Ofx1Qr8gCDLOC68NxpU+Y/FwsITu3ajttRXNzal2ES0IYi89pWM/jD39Vh91JItPg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH6PR04MB993913

Zonefs has a UUID in its on-disk super-block, but it doesn't set this
filesystem UUID in the VFS super-block, so FS_IOC_GETFSUUID, which is
handled at the VFS layer not inside zonefs, does not know about the
filesystem's UUID.

Set the filesystem's UUID in 'struct super_block' as well, so
FS_IOC_GETFSUUID will see it and pass it to the user.

Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---
 fs/zonefs/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/zonefs/super.c b/fs/zonefs/super.c
index 0fe2d277dcda..4e50e3ac53ca 100644
--- a/fs/zonefs/super.c
+++ b/fs/zonefs/super.c
@@ -1173,6 +1173,7 @@ static int zonefs_read_super(struct super_block *sb)
 	}
 
 	import_uuid(&sbi->s_uuid, super->s_uuid);
+	super_set_uuid(sb, super->s_uuid, ZONEFS_UUID_SIZE);
 	ret = 0;
 
 free_super:
-- 
2.56.1

