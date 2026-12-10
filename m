Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913545;
	b=lUFpC2bVYAq4DJ39WxE93KAUSe9KvGQ6sfBPPp9ahEjf9vO8jS4HGhiiN+mspnLZXXUI
	 CA1uhBX6wRjZTiuYzbt6EFMnNFygWNFVHUvBzR45TiZKVkEC6XIR5rKqh/JUFgvkUGy8y
	 WuOt+wS20RUL65AG+P6Hl5znSwTojAcOXNTdKdLI8okSNdC7I8fXj7FmVHRH6lqXnkyV2
	 2HyM4c5bL6xltfPsQVTIZYZm63lF0g8nOh3ethBehPZL0LKpckYVjQ+zzoV97BiN1nfza
	 PWSaUGeg0quprU94vj9HwCHx/cnQHN+egQLeZmBN7f+Yh5MBU6S3MfeY/wvqDQEv30g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913545;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=EuFORbEeZ0k1fcqNrFG2z1JjRN3kLzguoUHpeCio6Sc=;
	b=2lEK/JtazRkOwkPqhTunG92Pct3fr5EUKu8Rrq8Zq3+T6/tZ2YsGlTJ+ndaJOm/EkqDx
	 CBuqGbpdTnFIpIE7anTyDkUmE6jhGUN5fvGx3kimF7CHlBwCiz7PGsC2K1nA5a/s0LqKj
	 8tCD9YpWHvS7UcPiUwgATEXJ8ye3YyU3Usk4fMu/WsigUZxKhGyYVbmtUh+SX19nLenGb
	 7I9vVEAXtzgVON2b4zZGG5iWNpEwltFgYLeHjBk7ezosiZGS7c3vskLHxoa8AkxwnwUeW
	 xU7vWThc9kxsmcceObVg/XbjvMLZr3Q9Csfj5cZ7WSqA4YLsmBONTV+xrwdVs21pQKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GxfrfNUI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012025.outbound.protection.outlook.com [40.93.195.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CE1606A334;
	Thu, 10 Dec 2026 14:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CE1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GxfrfNUI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lV9+ZUSvjXxXfJCC2H6XY8FdEoCjK0BvwEL+wJMI0fDnNJcR4U10n6zilSra/kaLDPhVdCsAsRrnXaW/oGTI4zJUXag3dOkh0V0wY/4s0d7aGvqB9affSGYqGs57JSE1unTSnA+XR8hBPgSEaKSEgfq1+TkYOKhK4omesusskDXRCy23ouFvfEW487gDjXLue7YVCNIZGBajoWiI5B8DRDrD1hu88yjrUYosj+8o9VF5MLJ4ZjJjN1QkDCiE7UCvhd0duyzSERia0Pk7vHKzVjuEb1zXiCK1KZQIfa0OZqmuJTJrlvbdKDNofh/2/CzM8hZKRMgdImdRt6zz/3MIMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EuFORbEeZ0k1fcqNrFG2z1JjRN3kLzguoUHpeCio6Sc=;
 b=j8R0i/loybBIiNZkQYZJgBZE1j+4T3556wSkSN1bxgyBql6qALavr7eNNSm9wQ8zpS1gCsAvq7ygsTUpqlm3hUqAr7/mRO9+LVngYANBEWLS3B8rY4mF4So4rjntiPy8EeoJ5Qy5Mf+/8yoUioZu8AJSBVa2JtzgaJtzEBp/ZYI2T3J3L/HDfQ13rDKg/fFdT1iQTmIW7HbNgDCyl5mAuWRzJ5XbsXRkKnsPouibeHixMbjBIAGFuG0nLSlUuxwoiRdOc0MibYF96dn677eOquYFR8i1sUiHccC1UShLHIJ64GKo4Ek+rMbZe/Cc57iKifOGlw02XuifINkbXIfIMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EuFORbEeZ0k1fcqNrFG2z1JjRN3kLzguoUHpeCio6Sc=;
 b=GxfrfNUIKdPiejc+WQ9g7h2g77YMi/l7Bg+1eKmnIKayS9r5/8UoONSdbDBbpek3BUgdTiyPFSnauukwn5/RF6u993QQVDWpJD3Sasl6W+eKIbajnDE5N/EGC6dcW/NwKeDFxNwRu6ix3gSiR1i3az1vqJyaIz7c7ek9VOjKdZI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 LV3PR12MB9412.namprd12.prod.outlook.com (2603:10b6:408:211::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 10 Dec
 2026 14:38:57 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 14:38:57 +0000
Message-ID: <afadd440-4b50-483c-919a-da484afdb823@amd.com>
Date: Thu, 10 Dec 2026 08:38:54 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
Content-Language: en-US
To: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
Cc: Jarkko Sakkinen <jarkko@kernel.org>, linux-integrity@vger.kernel.org,
 Peter Huewe <peterhuewe@gmx.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 linux-acpi@vger.kernel.org
References: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
 <2ee33c62-5767-4a21-9c83-fd64a671ce00@amd.com> <axcvg2JTSQShx2pZ@kernel.org>
 <1fb78539-2710-41fd-9252-a301f764b488@amd.com> <axczYAmJr6l-l50U@kernel.org>
 <CAPuGFs06O_3-6QFBh1saD__1zHLPvaK5KFoaoViR9aRo8gKJoA@mail.gmail.com>
 <7f177b4d-c06e-47fc-a074-0f1529694e38@amd.com>
 <CAPuGFs1uLUr-jX=8oWzo1Dxk-DRL8bGWuNDytQERx_-_tqELfQ@mail.gmail.com>
 <CAPuGFs08XHBtj3oWvyK_4awv6UDrhjenW+ALdcQinnGgQXp_qQ@mail.gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <CAPuGFs08XHBtj3oWvyK_4awv6UDrhjenW+ALdcQinnGgQXp_qQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR15CA0030.namprd15.prod.outlook.com
 (2603:10b6:610:51::40) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|LV3PR12MB9412:EE_
X-MS-Office365-Filtering-Correlation-Id: 70c7be96-6fbb-4dd5-1ee3-08df56cb5237
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|261026140227099003|261028144727099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	UCWZnF0+vhTE5e9LCNBKrs40WGSelOtMaUwuEWMVxZJIndF77WqmygEHQQtp5UpjGN/HwEeM/ftQykAfcKnU3rI9VxxvPUTnE4yRmXw/P8aYTvYF9Kt/zb494cXVz8nRkmQBfzLb6u3KNbVEsaFXR2RrF/x7J655GmpACuDyLNzqSuSHAGgEmYLr/yEAkhDeCJXykUrWMLkm8Ns5M1LDwkg/2unheZg0L7/onTr76mCpuPrOZ3WliSM9pRkcOE/yrv3c+yl0kl9fRBylG3PyTdFMEDY9KLaWH1KZnAp/LYHAOXwsZhgsVwhjtVpxQ8B2qRx/y+kuNZCxRazfNmdq1L1JsFJ8DpnQSeiOnuzoqSpgXoAOcBi5r/DiUIX6bmlatve33lCZk9b/hN5Vru7nMBkS8NWhpwN01e07zg9UzpEORRBXEpxvoSHABoqxkRPAXN8XlCi1lTUqNYheplWaw9DY9gEukwaQPlG/8zUIHWDj9whupb83jUYgijz5ChoIaV2Gf+xQjy3arhk6SvQWHbHqviDGFM1NDnlTq+WPki2zWzEUl61Cde99QnodV7grpkj6vGOlQN84+TRxJ6s01vLwgR1abh9020ZX/TEgg/vS7HQnRQnRgDT27V6uUnJWSq7GcjQO01qdABbXqJOEQm2sfpi+lY7oWDzWBc8UO98=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eWJidm9qdzFmOE41THVqQnQ1cW9UcG84UXA3VEM4U09wQzQ4UWczbytRN3or?=
 =?utf-8?B?ZHgxdTh1UUt2VDhxWVdYRTNBbGVCQU1Cd2ZjaTVzS2MzUFkzYXVWcmMzU3k3?=
 =?utf-8?B?VkhYdURERWJMTGlsb3ZYMVA0Vmh2YWYvM2hCelpndmRYeUhkUnIrVkRSazU0?=
 =?utf-8?B?YW1IZXRGQXBpMnZYajdyREx1MU1kMGN3bW1WYkhRSUE4QWJ6WCtXT3dEOS9T?=
 =?utf-8?B?bTdSUnVZSUZLdmM5aXZXSkY4RUR3Y0dUMFBOVDBZdlNmbUhjN0YvZXM0MnpU?=
 =?utf-8?B?TFcvcHZmRGNhdVE2RW9qd21BRDdxTVF6RHl3RkJaQTZBaUowd2xaMVg3djR4?=
 =?utf-8?B?aXlabm9COWlnbUhnajZ2ZnVZOXBpa2d3ZUdMZThpY3FEQ0h5aVZZZ09UNFBO?=
 =?utf-8?B?M2JnMnpRT0ovTzEwTXRMeGVkS284eWk2dGlHcjNETnk0TGNEbmFMR2U5Q2lR?=
 =?utf-8?B?cW40K3A1Vkloc0lhQVF2RFNUOGNoT2dBZjZmYXZCSmtmdlRjaVF3cGtDZzhN?=
 =?utf-8?B?bmFnT0kwQ2tvdnBFWnhyYjhjSnRXa0M5U2NYOWhHU08yOGNYRk91NlZ5YnZ4?=
 =?utf-8?B?YnR1VisxZS9HQTBLRE5DQUc5NURrbk1scUl3WlhWaFgwR3dZdlIyalV5WUtQ?=
 =?utf-8?B?ejFyTFIwR3FmcUE2ODY1bUg4WWM4Uzk0K0ZteEFsb2tFNUdiM2tsaDVkMHpk?=
 =?utf-8?B?WHgxZ0RDMVJHQXV1bEQ5dEkzUTFiUVowY1p6ZmFMcTlpajczbHluNUVScUd1?=
 =?utf-8?B?N2tZR2kyQkpseVV3Y29YWVN1a3IrcGxNQXAySFhtdldrNk92UGVBV0QvMEth?=
 =?utf-8?B?RWdiTmxTYVF3K1Q1TjExTXY3TCtiTkJGR1o0cDk2RFpPY2pkZUtsTlNXc0pI?=
 =?utf-8?B?dDl4UmhUa2w5Q0l6YUZJZG5hOCtqTGVRWnpEeGFmYy9uUkJBNkk3azVxVE1M?=
 =?utf-8?B?OUV2V2tVMDU3b0M4Rzc1RXhrejM1QjYzOXkwc0RsVjI0VUNxR2U5b2pZVnhJ?=
 =?utf-8?B?ZWZQdm5yemhrak80b2ZsTmVZcVpGQjRkbGN6NkNtNUc0YUF5eXRDdWJvcmpP?=
 =?utf-8?B?SklkN3BRS0tSNFBtVzdpNHZTOHBzTDFaaWlIcTVLeGI3RGMvUW05aUdOQktE?=
 =?utf-8?B?UGZqa0dpbysvUHdNdEtVeVIreGNmTFh0UWl4dUFxY2RIaU4vdyt0Y2V4Skll?=
 =?utf-8?B?T0IxbzErYnNWM3cxMDloNkNta2ROckFlN1FnU29lT2g2N2VTNnJ1aGxhQmg4?=
 =?utf-8?B?SmJ1S0NNRHVZZ29tWUJRZjlqUTV4SGRXVzF5SmJhT0c3blNKcTczMk9peWx0?=
 =?utf-8?B?Z0VROUhlNlNjbGtTZU82MDJESUhSRGcyY0MrUlA0MFF3UGMvYWFnODNCQXph?=
 =?utf-8?B?Vy9CdjN0ZnE0NmJZelBnL2tNYkE3emxMM2FBZHpzcC9GWmFjMnBoOHNiZzRv?=
 =?utf-8?B?ejdIVTl2K3hvUk5sLzc3SjgxZklZODNOSUFoUDBtWWxER3pPT2RybGhIUU5O?=
 =?utf-8?B?d3FkeU82QWlqWTcxU0lyelYzQjJzODFydjRKSFJteFRzMU5BNGdnWkovUWZF?=
 =?utf-8?B?Z3JhYWJHQzJ2RmxFTDZqUzAvMVdtdVBWMm1rL0hZUmZxd3c5VGx3TTVzNVpl?=
 =?utf-8?B?eWc0cVBZM3hvSzRaMjNuVXJBMTRlckRZQ3BsN3RBc3dOZ1hFNFNJWUxuaDUy?=
 =?utf-8?B?aHV3VDZHaUdRMlR0VWdqWm4zSXQ3M1p3cFZFMmg4N1lLYXJyUG1mNVNRakdL?=
 =?utf-8?B?RndNeE5PMys2QU1RNGRCdGh4RGczb3JsUjRxeWhiU3duNHpiWlF1enZCZG12?=
 =?utf-8?B?YllxbEdsYS9RLzc2NG9VTkRBbjBFN3FDWFhWNjJrc0RKV1VLdDEvRnlGdGR3?=
 =?utf-8?B?OTZlQzBOcHhIZ3Z2dGhtR2g2c1c3VTVuazQ1ZlRmSEZjTHhFUTIwNGxUR01L?=
 =?utf-8?B?QVF4SU5sUTRzUVFvaWtxN0IvSWRYUEJ0aCtDNUpScHpzYVEwUTF2dTJkcFlB?=
 =?utf-8?B?UXcrRU45bnZIWXliTjh6b2s2KzBydEtYdk1FLzI0cEhYNHEzek9hcFcwQzNF?=
 =?utf-8?B?WDBDOWpGSFh0VzZUREZsWmkvRWVoTUd4aGxCWDdTODlSSFdvTHlHR09MbklT?=
 =?utf-8?B?QXVoOWVPcndmV3dFano2YkhzazJuWENjc1N3VjNvdmVveFFQS0Qwa000ZkRG?=
 =?utf-8?B?SG1WSnNHWWY0K2V0WXU2RU5RNjNJMnQzSVVocmJOMUVRcHYwR1REZzM3ZDNp?=
 =?utf-8?B?UENQRjVEVHZwYjZydG5HUUNzQ3NEaWlndGlwRjhoZ3Y4TmlyUHBQME10T2d6?=
 =?utf-8?Q?Rd9U66No+qyHPKO+gq?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70c7be96-6fbb-4dd5-1ee3-08df56cb5237
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:38:57.0588
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Li/fg5cX+0wgJfC2XAwDteT6Mhcf1gvnNqu2VDxMC3Wpu/Q8Lkf8qv9jgYopFhEs/uxSC+D3icMHuJ9sCLUZmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9412



On 12/10/26 07:36, Nasrollah Hilmi wrote:
> Here is a draft you can use for your email:

Found the clanker. :P

