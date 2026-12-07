Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680336;
	b=zsTgv2Hiud63hSoPlZiPdXCaRXLZmaC/u8dBtG1v+qSVVtl/rZDA+NHxvoFsmlwojtZG
	 mBGrBb1sLGLsDL2sRaYefBiB9vM8Kz0JH+e/lo2qTP9cvzCNG8E0hMWxi1sTy6DGx1r5k
	 zODiYNOT+gMjqxjPeZpJRYK4LA5/y/Ge2utXHYqkZzpz/a8qXen7JvLhcsZ/9YRQCBhKC
	 m8pqZwnHBZpQ3HLS/Xd8z6Za9JIk4fnDe+l3ezRiXZTnAikuIDTiz4AunwgGdHU9HwH4z
	 WADZxZmkcGzNN7pRjq0aAIazfv3Yl2fx+PKXvviUdComQ+1WD2GI4n3LdoMkZnMBfyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680336;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Message-ID:Date:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=m/h+c2etZDSdZbQ6R2aA5qC9palxe5LzDKPAHC5n4fM=;
	b=kblXoURlbc9lmdYcxvu8Sw4TLCRRN62OB2w13yynR/N7UbelPW3hGS3x/HKjQAEy0CUV
	 7XkZ1IPfHJe/1CDeIEIhllY6+KFV8+lnWh1NDU8rf051bKk01a9/OYQO35fz4TU13S4X4
	 PZS/LAdPTW18Ax67P5sPsiABNVosSvpjrVECTc4JniZ4sGG7S0Dm911nHSrMGwBb+xBPw
	 xr5Y55JDstPPd2w/XdoECj2ZpOcecV9GziKcPa+LCcwhZLMj6nuzRb6zknvq5YJn4hvPY
	 U1W8fKOnypJAMrco07YLMg9Jw2S4AqDBWW80boVmXxtRcQhbK2XuVu2h4pr9L1GV3vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QVPJ7vaQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.51
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012051.outbound.protection.outlook.com [52.101.43.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCCA606A31C;
	Mon,  7 Dec 2026 21:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCCA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QVPJ7vaQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d5Rtji+08kdiCeju5I7+hRvIV0KivsKHlAlGfu4z5QfoR93iab5g4CNMtAE20Xq6CIHT+zIF1pPp786CR8g/t7663KAt/3AT1Gmb9ArN3luuVy5aruXuYKbrVvlR4PA+Ci3B3L3dfCM1z0RCWwhQO1oeiUfztIbG5RITJqHcJvJKknb1HlGzX1UNKx5lH9EO6PGR88QJKdyDrEw58YXYd7/Pzn5CgO5OCFF+v7jPvoyFXrAszLLmEdGrH2kE11Ci6IhvMkgewnhXTnDIs9/ChlamRzBMDZ8TtvOCToeDUdzS73W22FgKigO5GFu3IF4II2HQuAt6Tv2q3YQWJA6AxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m/h+c2etZDSdZbQ6R2aA5qC9palxe5LzDKPAHC5n4fM=;
 b=hJ1dka9DJ4+aUN7j7Cmp29pYL8Xe3kULEXVP4xTP9Em4/hmZpSE1i7MLtpQUUEU39hOqL4UD09w2Zn3Nch/NO62440uG+Sn1ZY+r36d0nIKgUaFP6K3kOV6XH+nkA0YTLSZxPmpSmRA+wdpWboyGtodw0zALbdh861szt55TZT515b7Lx8vEKCKNQHeosVcTnLo6jpgpSFW1UMrpgO3RFOemI07/cFyX3Hmr1jCFEbqvIsUr68XjR1BiScERfLnKKmqCKos0Bli5Y/LqoaK7o5uiWcZ09v5rCXVPHyjfJKNeoUEHwJzYE3wqONAlpyrXqSBxVfc3iN0sgvdvYyQaUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m/h+c2etZDSdZbQ6R2aA5qC9palxe5LzDKPAHC5n4fM=;
 b=QVPJ7vaQp1HkR2GMYmbyUEVfqCGhSJi4vS0ohJUpcmTCheUFS47HJW3PpunQMrAiG70//OWzg89BSn9UgyDCnTn8PCQE3up7i3JbxRlLiPndcyzLW1Hd2jAyVRrp6eq3EzSamUjBwmNl50MIEUcbYzArc0PbRIjYpuUHozyVeJI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 IA3PR12MB524589.namprd12.prod.outlook.com (2603:10b6:208:705::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:52:08 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:52:08 +0000
Content-Type: multipart/mixed; boundary="------------PrM9O2jy00Q54Irk9MN7qA50"
Message-ID: <2ee33c62-5767-4a21-9c83-fd64a671ce00@amd.com>
Date: Mon, 7 Dec 2026 15:52:06 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
Content-Language: en-US
To: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>,
 linux-integrity@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>, Peter Huewe <peterhuewe@gmx.de>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-acpi@vger.kernel.org
References: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
X-ClientProxiedBy: CH0PR03CA0413.namprd03.prod.outlook.com
 (2603:10b6:610:11b::11) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|IA3PR12MB524589:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f099690-eec0-49bb-c8d9-08df54ac5717
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|6049299003|366016|1800799024|5023799004|11063799006|6133799003|261009223027099003|3023799007|4053099003|18002099003|22082099003|56012099006|261021121427099003|261102123227099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+RKuJbHyD/4LO47Qfgwnhy9XnsYPdjkPJ9XprGwN9r3nJK2FvQ/W8e4JDOShc6SuC+3JcvEnmCWPgZiiFABPlSV5WbD0vNGwhaUiVkDUdOS+XcVJofBmIng3EsaTzDMwnUIaPNAZXXlqIolaU7xX65r2DZdSJvpy0ERvws2dz7trgz5dkGputLHzxQ3pkZr57H/93WalUcBjwVXj7PvNWoOKESZwv9XDRLa3G1ClyPZ44xGrIPHRIs7IIGXlbpYHemgFWsEg6oM0RkumyewMgiv7tKNfgROfe5UYnWGvZDLqQFm+DitLd1dRmhzEGi++Izf2UOKie/xZEMp/j91acWXUeCoBKA6u6H2XXYDfhzFbrHFM6d46TwZbD8zputc0yJp9hIa4ReJ+bIa42SsEQ+3AysRuaRr7lB0DCJpnKXHRQoHWDvSaA8O3BlLymyOltyXWBUo+Sn9HJiEaxJxIW0berJZJ7It7VOglu2dFtyl0j9jtCCVTidB3U8O//S0NN3nOHa2LlNBEKz10Se+/xtKet8pd8jEL6C+MenmL0u1X8PHK55PdGYaZnfY8PsxqU39iJ5OvTakv9pDthLpKanNoz8WXS6Z1b4y64xAvd4YZWSaNc/xVcSYWAIX2Ye0ILf1ROTRoFpLIqbnXYRwlTc1ls5pIghHR1OFH1HGab1Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(6049299003)(366016)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007)(4053099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261102123227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d096aWFpY1YxSkx0WGM4UVh1OVR5c0t1WHFEQ2pncTZKcDQrZ3JFTUVtL1I0?=
 =?utf-8?B?cXpUSldOb2hTaGtYa1lkSXNpRE5YRmgrUHl1ZHNuQ2xEV3RRYUNWcWRUVENh?=
 =?utf-8?B?MmQrVVpDREE3WXVFT3JEbG1xQ1RtbjFIOTVNRzA0U1BHMklYZUZ6Y1ZhNFBS?=
 =?utf-8?B?cjhDTDhabHNSSWMzVTk2WC9FNXcrazd4ZnpaNWcrUUhuSllOcWZwbHRFOURM?=
 =?utf-8?B?bUtOYkRFaGVOUHR3bjJDQkNNaEYrTU5SdkdNM0lKeTBDSXplMG5RMm5NS1pi?=
 =?utf-8?B?TEl5bFlTZ1k2eHFJU2lSVG05QW0xK2dtYm9mWnU3VnlGdTArbDByNGJScEhs?=
 =?utf-8?B?UEdtRDBMQUQ2RzBKZzlUM3JyQjVFNzFsRmdSMC9ZMGsvemVJSzNNZ2g1cThq?=
 =?utf-8?B?Mmxhdzg4WmhzNFRaTUdCYzBPMWt1TkpVUDl0NVN1RS96Uk9vMHNCTzI5ZmdS?=
 =?utf-8?B?VjZLYTdNS2tpWGlJaHlwN2FnMHJRdVM3dFd6L2I1Q0F6aEo1eVA4ZzdoOWpJ?=
 =?utf-8?B?bW1hYVQ5VVBsTnAvTkpiTDZ4UVl5NmJ0aUJNWE5tNlVzU2FTNndSTk53ZmRl?=
 =?utf-8?B?UkZMSHp3bzdhTTY0a25jaS90c0d5cXB6TFJEbHFaZXNJUEdRZGE3bkpIeG5H?=
 =?utf-8?B?dWNudEFvanJiREduNUpUV3o5d0ZRM2Z6dVZTajBhSnBoUjJNSHFjYWFIZTNv?=
 =?utf-8?B?dVlDbm5pZGM2MUpnV1lnZ0tSTUk4MVdZanpYWWZRVGdnN2N0ZlFOYXpMNG8z?=
 =?utf-8?B?REJYK3hXN1Jya0JyajJiUitxelhzeiszci9heXd6akQ2VktXSkdoc3Y4VHhw?=
 =?utf-8?B?M25TWlpIOFpLSTJsU0MvbjRTODNmRldXaytiTEtaSG5DdHB1Zjc4TXFqdHlJ?=
 =?utf-8?B?dmNncFdXaERuZ1lEVzJZS3hJVXRpWmZJa0tRUkIxcHMrS0hJaWdrM2xRR1l3?=
 =?utf-8?B?ZGsxNnA5ZHVPWCsxZjNvY0Q1NkxFb2E2dVVIMVFYa2hyMHYzYTltcm5zMXV3?=
 =?utf-8?B?SC9EdlFNZHFxNi8wUm4yY0haZXlwdFkrUkxFRDJaUmFYQlNxcFF6bTdWQmg1?=
 =?utf-8?B?MURnd0NSM3ZsNE45YkZPTERQR1QwSEV5Y0dlb29HUHVkZVhLR0NiRkk1OVFY?=
 =?utf-8?B?TmtKcXJSMkN3MEhmcHI5M1ZaTk9YcFhsWUcvZGgxc0JIVENJVVlHVUZXQVUx?=
 =?utf-8?B?clArYVN2YnM0RXMwR0lmaUs0cFRDN2taNlBRaVhwSHhUZG5JN3FBRWtxVlNU?=
 =?utf-8?B?bHhJQTZUUEJjcWpqc3cvZjQ4M0xFeWtEMFNoWUdLUDl6MTRGeHp1a2N0VTZ6?=
 =?utf-8?B?clBOanlxeFNEdFljb0lOZllGUkpsM3JLR2NwSS9GMUlmcUhhK2M3Q2pNL1dI?=
 =?utf-8?B?MHNValR0ZHRGVE1wUi9PbTN2TlNER0dDemVEaVJ6L3pBd1dLLzliMHI5bDBy?=
 =?utf-8?B?cmVJRmYxMDh3U3ZJSWtkMko5WThkSWNRNERIdWtWcXFnLytPT1A2TDloSTFv?=
 =?utf-8?B?N3JjcndqMVNlUk51UWdkTllVZ0t1UDRyYmljcXlQWUMvL2Y2T1JrcnpkS0R4?=
 =?utf-8?B?aFdPL3JGcnBoQnM1L0RMTVVzTDB3Z05Ec29FeW90V0wyUzFWbnVpTFp1QzJX?=
 =?utf-8?B?RC9TTFpOVWlQbGp5eEZvdHBHMjNQV1JVckZFRmIyT1NJbGNuYlVWa2M0Y24r?=
 =?utf-8?B?WGU5RGt5MFJlK3hXcWNMdk9wSEh4bVVaRjlCSEpMd1hENGp1UVRPNWJoOVlp?=
 =?utf-8?B?a3pYbk9sdTJqSFk0L0ZYemdVYTI0NlZBenR4bEZXRmRNa1VvajVUcWRRYmFv?=
 =?utf-8?B?OUlrZkpUdElJa1ZIdFFNR3BRVXdFdWo0cW1LNU5hSDRQVW9aVUNUQWgvdUVx?=
 =?utf-8?B?aHl3Myt2TDExciszbXkvOEtKS3dtTCtsOVBHUDUyc1kzYXIrRkxtNFgrNWdk?=
 =?utf-8?B?NWsrZG1JZStiaDQ0SGZBN3VoTUNLNVhVMUFRcnBaSm1MakptWWhHNllDQTU5?=
 =?utf-8?B?Y0xNMStYU3BjSngzTHV5YlB4WUN5NFlyNkVydnpWUDZJU1JZV2hreDR5L1hH?=
 =?utf-8?B?MzNjVU1aQUE5NUx2SklnK2JWKzlvTDVqeE9aNTNmZzBtaGxHUHFURUJUYkRz?=
 =?utf-8?B?Tk1YdDhaNThvZnZjQ05vTWQzVGNSNWgwVVVVeitDUU9PZlFvUyttUFlzVkg2?=
 =?utf-8?B?QWFTQ0VsV2VVaFpxemZiL0Jzam9BdFI2Wmt0U2pzWWFjVmpzWXJ3ZHNmSVBh?=
 =?utf-8?B?UnJ4d3ZncENyMzF0OTFSa3JxYkJ6VktoeWowL2N0SnIrZ0lyUHhrVDIzcENP?=
 =?utf-8?B?cEVLZWRjd09Fd0VsSnVuVW9vc2tRaXk1OTZmSHhqclZGdm9FanBodz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f099690-eec0-49bb-c8d9-08df54ac5717
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:52:08.4010
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IM6B4pNmNefe/BZ2ZMN8wCb3ToOp7QI7ltKT+i6QP5D44LK93Ni7cFy/KouyF4+sk0sYRRnfUqrp5cwOhyuL/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB524589

--------------PrM9O2jy00Q54Irk9MN7qA50
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/7/26 15:32, Nasrollah Hilmi wrote:
> Hello,
> 
> I am reporting a firmware/driver interaction bug affecting the AMD fTPM
> on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.30) across
> Linux distributions, where every single TPM 2.0 command incurs an
> unconditional ~506-508 ms delay on Linux (adding ~56 seconds to boot and
> ~9 seconds to shutdown), while working normally on Windows.
> 
> Hardware / System Info
> ----------------------
> - System Vendor:  HP
> - Product Name:   OMEN Laptop 15-en1xxx
> - Product Family: 103C_5335KV HP OMEN
> - Product SKU:    3B7M9EA#ABE
> - Board Vendor:   HP
> - Board Name:     88D1 (version 75.75)
> - BIOS Vendor:    AMI
> - BIOS Version:   F.30 (10/21/2025)
> - CPU:            AMD Ryzen 7 5800H with Radeon Graphics (family 0x19,
> model 0x50, stepping 0x0)
> - Kernel tested:  7.3.6-11-omarchy (also reproduced across multiple
> other Linux distros/kernels)
> - ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQOEM
> 88D1 00000001 HP 00000000)
> - ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: tpm_crb_acpi)
> 
> Symptoms
> --------
> With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors or warnings
> (only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
> Disabling hwrng`).
> However, every single TPM2 command (GetCapability, SelfTest, PCR_Read,
> PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 ms:
> 
>    - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 ms/cmd)
>    - IMA boot aggregate (11 cmds):            5.566 s  (~506 ms/cmd)
>    - systemd-pcrmachine + tpm2-setup-early:  20.213 s
>    - systemd-pcrproduct + tpm2-setup:        14.728 s
>    - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 ms/cmd)
>    - systemd-pcrphase (9 cmds):               4.564 s  (~507 ms/cmd)
>    - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 ms/cmd)
>    - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 ms/cmd)
> 
> Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot without
> the delay).
> 
> Root Cause (Decompiled DSDT)
> ----------------------------
> Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d` reveals
> a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_.TPM_._DSM`
> for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd-f0203c0368d4`
> (`crb_acpi_start_guid`):
> 
> 1. At root scope (line 143):
>         Name (FIRT, One)
> 
> 2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
>         Method (STRT, 3, Serialized)
>         {
>             If ((FIRT == One))
>             {
>                 Sleep (0xFA)
>                 Sleep (0xFA)
>             }
> 
>             OperationRegion (TPMR, SystemMemory, FTPM, 0x1000)
>             Field (TPMR, AnyAcc, NoLock, Preserve)
>             {
>                 Offset (0x04),
>                 FERR,   32,
>                 Offset (0x0C),
>                 BEGN,   32
>             }
> 
>             Name (TIMR, Zero)
>             If ((ToInteger (Arg0) != Zero)){}
>             Switch (ToInteger (Arg1))
>             {
>                 Case (Zero)
>                 {
>                     Return (Buffer (One) { 0x03 })
>                 }
>                 Case (One)
>                 {
>                     TIMR = Zero
>                     If ((AMDT == One))
>                     {
>                         While (((BEGN == One) && (TIMR < 0x0200)))
>                         {
>                             If ((BEGN == One))
>                             {
>                                 Sleep (One)
>                                 TIMR++
>                             }
>                         }
>                     }
>                     ...
>                     Return (Zero)
>                 }
>             }
>             Return (One)
>         }
> 
> 3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4 resume):
>         Method (SWAK, 1, NotSerialized) { FIRT = Zero; ... }
>         Method (OWAK, 1, Serialized)    { FIRT = One;  ... }
> 
> Two firmware bugs combine here:
> - `STRT` sleeps `2 * 250 ms = 500 ms` whenever `FIRT == One`, and NEVER
>    resets `FIRT = Zero`.
> - Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT = Zero`)
>    followed by `WAK_ -> OWAK` (`FIRT = One`), leaving `FIRT` permanently
>    stuck at `One`.
> 
> Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
> `crb_do_acpi_start()` on every TPM command when `priv->sm` is
> `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
> `ACPI_TPM2_START_METHOD` (2),
> every TPM2 command hits the unconditional 500 ms sleep (~506-508 ms with
> timer slack).
> 
> Note that in the `AMDT == One` path of `STRT`, the ACPI Start method
> does not even trigger command execution: `crb_send()` has already
> written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `STRT` only
> polls `BEGN` waiting for completion—which `tpm_transmit()` already does
> via `crb_status()`.
> 
> Verification
> ------------
> Loading an initrd ACPI SSDT override that clears `\FIRT = Zero` at early
> boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates the
> delay:
> 
>    Metric                                    Before     After
>    ----------------------------------------  ---------  --------
>    tpm_crb_acpi probe                        2018 ms     ~10 ms
>    IMA boot aggregate (11 cmds)              5566 ms      17 ms
>    systemd-pcrmachine + tpm2-setup-early    20213 ms      83 ms
>    systemd-pcrproduct + tpm2-setup          14728 ms      59 ms
>    systemd-pcrphase-sysinit                  4565 ms      34 ms
>    systemd-pcrlogin@1000                     4064 ms      52 ms
>    24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8 ms (1.91
> ms/cmd avg)
> 
> Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 active.
> 
> Suggested Kernel Fix
> --------------------
> An initrd ACPI SSDT works as a local workaround, but is blocked when
> UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECURE_BOOT`)
> is enabled.
> 
> In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS_VENDOR`
> "HP" and `DMI_BOARD_NAME` "88D1", or more generally checking whether
> skipping `crb_do_acpi_start()` is appropriate on affected AMD fTPM
> platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD`) that
> skips calling `crb_do_acpi_start()` in `crb_send()` — while preserving
> `tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` are not
> unexpectedly enabled — would fix this permanently across all Linux
> distributions and under Secure Boot lockdown.
> 
> I am happy to provide full `acpidump` / `TPM2` table dumps,
> `tpm2_getcap properties-fixed` output, or test any proposed kernel patch
> on this hardware.
> 
> Best regards,
> Nasrollah Hilmi
> 
> TPM2 ACPI table (hex):
>   54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
>   38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
>   00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
>   02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>   00 00 01 00 00 c0 d1 b6 00 00 00 00
> 
> tpm2_getcap properties-fixed:
> TPM2_PT_MANUFACTURER:
>    raw: 0x414D4400
> --
> TPM2_PT_VENDOR_STRING_1:
>    raw: 0x414D4400
> --
> TPM2_PT_VENDOR_STRING_2:
>    raw: 0x0
> --
> TPM2_PT_VENDOR_STRING_3:
>    raw: 0x0
> --
> TPM2_PT_VENDOR_STRING_4:
>    raw: 0x0
> --
> TPM2_PT_FIRMWARE_VERSION_1:
>    raw: 0x3005D
> TPM2_PT_FIRMWARE_VERSION_2:
>    raw: 0x20005

Can you please open up a kernel bugzilla and attach full acpidump.

Also; please have a try with this debugging patch.  I'm not sure we 
really want to do this, but it would be good to confirm your purported 
root cause.

Thanks,
--------------PrM9O2jy00Q54Irk9MN7qA50
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-tpm_crb-Skip-the-redundant-ACPI-start-method-on-AMD-.patch"
Content-Disposition: attachment;
 filename*0="0001-tpm_crb-Skip-the-redundant-ACPI-start-method-on-AMD-.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSBhOTc0MTc2MjA3YzA0YzA2MDAzNWRlMWZkYzhkZjM0NzI4ZDcwNWZiIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBNYXJpbyBMaW1vbmNpZWxsbyA8bWFyaW8ubGltb25jaWVsbG9A
YW1kLmNvbT4KRGF0ZTogTW9uLCA3IERlYyAyMDI2IDE1OjQ5OjQxIC0wNjAwClN1YmplY3Q6IFtQ
QVRDSF0gdHBtX2NyYjogU2tpcCB0aGUgcmVkdW5kYW50IEFDUEkgc3RhcnQgbWV0aG9kIG9uIEFN
RCBmVFBNcwoKRm9yIE1TRlQwMTAxIGRldmljZXMgY3JiX3NlbmQoKSBhbHJlYWR5IHdyaXRlcyBD
UkJfU1RBUlRfSU5WT0tFIHRvCmN0cmxfc3RhcnQgaXRzZWxmLCBhbmQgdGhlbiBhZGRpdGlvbmFs
bHkgZXZhbHVhdGVzIHRoZSBBQ1BJIHN0YXJ0IF9EU00Kd2hlbiB0aGUgVFBNMiB0YWJsZSBhZHZl
cnRpc2VzIEFDUElfVFBNMl9TVEFSVF9NRVRIT0QuIE9uIEFNRCBmVFBNcyB0aGUKZmlybXdhcmUn
cyBzdGFydCBtZXRob2QgZG9lcyBub3QgdHJpZ2dlciBhbnl0aGluZzsgaXQgYXQgbW9zdCBwb2xs
cyB0aGUKc2FtZSBjdHJsX3N0YXJ0IHJlZ2lzdGVyIHRoYXQgdHBtX3RyYW5zbWl0KCkgYWxyZWFk
eSBwb2xscyBmb3IKY29tcGxldGlvbi4KClNvbWUgZmlybXdhcmUgbWFrZXMgdGhhdCBjYWxsIGV4
cGVuc2l2ZS4gT24gYW4gSFAgT01FTiAxNS1lbjF4eHgKKGJvYXJkIDg4RDEsIEJJT1MgRi4zMCkg
dGhlIG1ldGhvZCBzbGVlcHMgMiB4IDI1MG1zIHdoZW5ldmVyIGEgZ2xvYmFsCmZsYWcgaXMgc2V0
LCB3aGljaCBpcyBuZXZlciBjbGVhcmVkLCBzbyBldmVyeSBUUE0gY29tbWFuZCB0YWtlcyBhYm91
dAo1MDBtcy4gQSBib290IGlzc3VlcyBkb3plbnMgb2YgY29tbWFuZHMsIGFkZGluZyByb3VnaGx5
IGEgbWludXRlIHRvCmJvb3QgYW5kIHNldmVyYWwgc2Vjb25kcyB0byBzaHV0ZG93bi4gT3ZlcnJp
ZGluZyB0aGUgdGFibGUgd2l0aCBhbgpTU0RUIGlzIG5vdCBhbiBvcHRpb24gd2l0aCBTZWN1cmUg
Qm9vdCBsb2NrZG93bi4KCk90aGVyIEFNRCBmaXJtd2FyZSBjb25maXJtcyB0aGUgbWV0aG9kIGlz
IG5vdCBuZWVkZWQ6IGFuIEluc3lkZS1iYXNlZApSeXplbiA3NjQwVSBwbGF0Zm9ybSByZXBvcnRz
IHN0YXJ0IG1ldGhvZCAyIGFuZCBpdHMgc3RhcnQgX0RTTSBtZXJlbHkKcmV0dXJucyBzdWNjZXNz
LCB3aGlsZSB0aGUgVFBNIHdvcmtzIHdpdGggb25seSB0aGUgZGlyZWN0IENSQiBzdGFydC4KClNr
aXAgdGhlIEFDUEkgc3RhcnQgb24gQU1EIENQVXMgZm9yIE1TRlQwMTAxIGRldmljZXMgdGhhdCBy
ZXBvcnQKQUNQSV9UUE0yX1NUQVJUX01FVEhPRC4gVGhlIGRlY2lzaW9uIGlzIG1hZGUgb25jZSBh
dCBwcm9iZSB0aW1lIGFuZApjb3ZlcnMgYm90aCBjcmJfc2VuZCgpIGFuZCBjcmJfY2FuY2VsKCku
CgpSZXBvcnRlZC1ieTogTmFzcm9sbGFoIEhpbG1pIDxuYXNyb2xsYWguaGlsbWlAZ21haWwuY29t
PgpDYzogSmFya2tvIFNha2tpbmVuIDxqYXJra29Aa2VybmVsLm9yZz4KU2lnbmVkLW9mZi1ieTog
TWFyaW8gTGltb25jaWVsbG8gPG1hcmlvLmxpbW9uY2llbGxvQGFtZC5jb20+Ci0tLQogZHJpdmVy
cy9jaGFyL3RwbS90cG1fY3JiLmMgfCAyNCArKysrKysrKysrKysrKysrKysrKysrKysKIDEgZmls
ZSBjaGFuZ2VkLCAyNCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9jaGFyL3Rw
bS90cG1fY3JiLmMgYi9kcml2ZXJzL2NoYXIvdHBtL3RwbV9jcmIuYwppbmRleCA0NmNkNzUzYzBj
YWIzLi42Y2I4ZGVhM2EyMzQwIDEwMDY0NAotLS0gYS9kcml2ZXJzL2NoYXIvdHBtL3RwbV9jcmIu
YworKysgYi9kcml2ZXJzL2NoYXIvdHBtL3RwbV9jcmIuYwpAQCAtMTA0LDYgKzEwNCw3IEBAIHN0
cnVjdCBjcmJfcHJpdiB7CiAJdTMyIF9faW9tZW0gKnBsdXRvbl9yZXBseV9hZGRyOwogCXU4IGZm
YV9mbGFnczsKIAl1OCBmZmFfYXR0cmlidXRlczsKKwlib29sIHNraXBfYWNwaV9zdGFydDsKIH07
CiAKIHN0cnVjdCB0cG0yX2NyYl9zbWMgewpAQCAtMzk1LDExICszOTYsMzMgQEAgc3RhdGljIGlu
dCBjcmJfcmVjdihzdHJ1Y3QgdHBtX2NoaXAgKmNoaXAsIHU4ICpidWYsIHNpemVfdCBjb3VudCkK
IAlyZXR1cm4gZXhwZWN0ZWQ7CiB9CiAKKy8qCisgKiBPbiBBTUQgZlRQTXMgKE1TRlQwMTAxKSB0
aGUgQ1JCIHN0YXJ0IHJlZ2lzdGVyIGlzIGFsd2F5cyB3cml0dGVuIGRpcmVjdGx5CisgKiBieSBj
cmJfc2VuZCgpLCBhbmQgdGhlIGZpcm13YXJlJ3MgQUNQSSBzdGFydCBtZXRob2Qgb25seSBwb2xs
cyB0aGF0IHNhbWUKKyAqIHJlZ2lzdGVyIGZvciBjb21wbGV0aW9uLCB3aGljaCB0cG1fdHJhbnNt
aXQoKSBkb2VzIGFueXdheS4gU29tZSBmaXJtd2FyZQorICogYWRkaXRpb25hbGx5IHNsZWVwcyB1
bmNvbmRpdGlvbmFsbHkgaW4gdGhlIG1ldGhvZCwgY29zdGluZyB+NTAwbXMgcGVyCisgKiBjb21t
YW5kLiBEb24ndCBjYWxsIGl0IHRoZXJlLgorICovCitzdGF0aWMgYm9vbCBjcmJfc2tpcF9hY3Bp
X3N0YXJ0KHN0cnVjdCBjcmJfcHJpdiAqcHJpdikKK3sKKyNpZmRlZiBDT05GSUdfWDg2CisJcmV0
dXJuIGJvb3RfY3B1X2RhdGEueDg2X3ZlbmRvciA9PSBYODZfVkVORE9SX0FNRCAmJgorCSAgICAg
ICAhc3RyY21wKHByaXYtPmhpZCwgIk1TRlQwMTAxIikgJiYKKwkgICAgICAgcHJpdi0+c20gPT0g
QUNQSV9UUE0yX1NUQVJUX01FVEhPRDsKKyNlbHNlCisJcmV0dXJuIGZhbHNlOworI2VuZGlmCit9
CisKIHN0YXRpYyBpbnQgY3JiX2RvX2FjcGlfc3RhcnQoc3RydWN0IHRwbV9jaGlwICpjaGlwKQog
eworCXN0cnVjdCBjcmJfcHJpdiAqcHJpdiA9IGRldl9nZXRfZHJ2ZGF0YSgmY2hpcC0+ZGV2KTsK
IAl1bmlvbiBhY3BpX29iamVjdCAqb2JqOwogCWludCByYzsKIAorCWlmIChwcml2LT5za2lwX2Fj
cGlfc3RhcnQpCisJCXJldHVybiAwOworCiAJb2JqID0gYWNwaV9ldmFsdWF0ZV9kc20oY2hpcC0+
YWNwaV9kZXZfaGFuZGxlLAogCQkJCSZjcmJfYWNwaV9zdGFydF9ndWlkLAogCQkJCUNSQl9BQ1BJ
X1NUQVJUX1JFVklTSU9OX0lELApAQCAtODcyLDYgKzg5NSw3IEBAIHN0YXRpYyBpbnQgY3JiX2Fj
cGlfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKIAogCXByaXYtPnNtID0gc207
CiAJcHJpdi0+aGlkID0gYWNwaV9kZXZpY2VfaGlkKGRldmljZSk7CisJcHJpdi0+c2tpcF9hY3Bp
X3N0YXJ0ID0gY3JiX3NraXBfYWNwaV9zdGFydChwcml2KTsKIAogCXJjID0gY3JiX21hcF9pbyhk
ZXYsIHByaXYsIGJ1Zik7CiAJaWYgKHJjKQotLSAKMi40My4wCgo=

--------------PrM9O2jy00Q54Irk9MN7qA50--
