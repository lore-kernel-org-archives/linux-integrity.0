Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682522;
	b=GH2IVeEixCsEWSlKXDLv29rZray8iFlNTFj87k2nXcKdKIIn9NuzaECGC00ZxKX4fNkj
	 tX6VdKUXHGT0VzFRthr2sQYne29NLzQjXnAX9VFc19Nj1V5BqIhfnHo2HRHyUAUyJryAK
	 WeCW0pjoec0xkR50NmdhWzJseBRM8IecNlG6fWfs1Eje/0OUuksGFygSsDY13tMgQtxeg
	 tVDjPeY2PdgDM76CjxSJSNg8MfTkGlNQYjh3WORUdYw3jZUthiiqyw9+nEjLm0HOBo7Ny
	 C0Y97LTq6YFAv0xh2KKdbj7pzxUh4v813NbgaTmbAo/4eNgBqAzRARaT+I41XZTEoww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682522;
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
	bh=wUeM70XefWcJUpWaAMe+59QrMF84yRJzs6wiLQvrPco=;
	b=qv+jryaxyOcZn2xEdEuyJg3tdx/wBA9OW4qFGjonzx6QYkt8DIxwvSlON93/xQRVMMaG
	 y2dcv27bdcMM4Uwj9fYQ738sI1y5NhWJxAQ5arEe1gPcKnGBFj3Gbo2/s+K4FHPCoqExZ
	 Buo84HiP2+ka2MzWgfuFCDpdKXgif8ytH8l35v2iWU640PJZwRxffxz5+O4e0iEby6gGi
	 5tKOfOxv5u3vf0QqA7/yHbqqTo2/Wa+ufXtpFPHffe/P9UbD38jx0slSpluyDA1zt0CMg
	 n3DfXDsK2oR/YEPRGW01UkIrG1XqY567zPcgi+WFR9NAoj0cFkyXjQtzuRN6THedEmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kLf5e52z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.30
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011030.outbound.protection.outlook.com [40.93.194.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF3C606A31D;
	Mon,  7 Dec 2026 22:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kLf5e52z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pxu190YgRV3kR4unYOcpJy2ya2BKiL6PrvFLiHRy+ojMl/0TEieQa+gaTFseFEbMqcbOAEzy1fDy1SmHHRMFA5fyYyDHkUyK2vTg3FltYzW8aeBkA4+qL38+WE4vffQzaWR4H3p5LPfiuv6YMxM8QcFP02x05GH48sIjOidtl1shpF9oj6qT3L9YdCPOeltkH8BTSBwowth74Dwyuvs70WfilUt2+qm+Ba52gdcp0bjXzV5ArlvvPmQwilRKWCghvzbfw0dct8VsHaueZw1ninm1cpoDFYHKBOCaSZ+HthmHlQNxSEC7kfppAFCib1zu/FSXA0dtXJFZxi4RJw1axw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wUeM70XefWcJUpWaAMe+59QrMF84yRJzs6wiLQvrPco=;
 b=CYUQEPMCtrQpXV2Mbib0URaQlEnYnprE9SqTF1MOvW1WnTeCGKaMNH5zxz5HNK1M2afxm/rqPYnzxIHaxO6dzR4csOVYmmFIPeHEXUU0MbW8VNMi/jB55r5c01/GhzuC6BXLJQedFif6SrZ6omZ1lXBm8gn1YX0fSCIvy0eQBpNFK8crSUeJJwS4C3CtLY/yyYS1AYeDRIaJhVzAbmgpccYdQMah8jXI8DJuY6j0Gk67nRo/tLgH0TihfKDOg8cak/WQdWIW3PpmiFy3dwdWG/T2AajQWiJFDjOFKZyoQT+1up87Y+FnSG1TNQrGS28llLHCPyvjc3uNE5XGMiG+/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wUeM70XefWcJUpWaAMe+59QrMF84yRJzs6wiLQvrPco=;
 b=kLf5e52zqeB2fgGyVcQV4QjjHqrNI1YZQ/CRV9EwPgZX2c8qsoch+V9y5ukc+a05XmBkhM2aHIAUIK9PjrXOUDeUUToHo0MI9yqMktlWa59YphcXp/uGTUFMYIupujJG7+dnTO6+Y6BJwuuMnam3jaRTJQP4bOMV3dyHrqc7aNA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5852.namprd12.prod.outlook.com (2603:10b6:208:397::21)
 by PH8PR12MB7373.namprd12.prod.outlook.com (2603:10b6:510:217::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:28:38 +0000
Received: from BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b]) by BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:28:37 +0000
Message-ID: <969e5fe5-9989-4002-82a3-a9b10f3aba27@amd.com>
Date: Mon, 7 Dec 2026 16:28:35 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
Content-Language: en-US
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>,
 linux-integrity@vger.kernel.org, Peter Huewe <peterhuewe@gmx.de>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-acpi@vger.kernel.org
References: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
 <2ee33c62-5767-4a21-9c83-fd64a671ce00@amd.com> <axcvg2JTSQShx2pZ@kernel.org>
 <axcw1fs1wMKnzD9-@kernel.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <axcw1fs1wMKnzD9-@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH2PR16CA0002.namprd16.prod.outlook.com
 (2603:10b6:610:50::12) To BL1PR12MB5852.namprd12.prod.outlook.com
 (2603:10b6:208:397::21)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5852:EE_|PH8PR12MB7373:EE_
X-MS-Office365-Filtering-Correlation-Id: 37b9e2d8-44a9-4bda-6872-08df54b16fa9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|4143699003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	hSCgcdi2SD6xa7748/ia6Nvh/fdwBblQrUZRrulaB6+3KKCDbIu2qFCPefHbUWDypzxG1Y4jyLkxesR3THHWfUzApihWrpXX/MX8Rm1KCIgnvOqBbNWTZPCfYy/ws7OTCPMK8AoXumWuYyV4Hy1N6BqydcWUm1uoqgQbjMqDmmeBJiDKayiouPxZY6YCdXd69LvZpBa912raR1itZ4eGWKGuRkqFb+y0vZ8limmQwAQzrCSScMJZq8JQmbdq1J0VucDfx3H3WLLpz9dWNvlZbkCvKtb1mzoMWI+Wvir8ush5R0VmA3ldXrvqHMtKhDFvnzBmdzgxJTcghPuLC/5BAC+MXmkaFccE1jG4cPKyn+m3rLlWjSg5YnkfMNxhR9yFtqETPyeKxARC2g9tr41dVmK4TkEwCrg1XKr6sQiIyMmjtUQl5mVo4uDv2ZTh/RptC2VAPJRz/he9QADd8NaEr3r8QpZ2XuGwrfFq30NxSf5rJ27iNs1aGYtlsaw0s0ApJOpv2ChDISlJuH3QpF/1mUUaFEunSSfN+SAUQj6es5s5b5EXUO5J5z5uGM6zYFUYV5OBUEMh5EwqEKNRbQQ0LyakJ2yjDESdYwVJruZX/5qg4awJtB98GsE6XS+T3dxFRIzcq9MF2BqXo3bccQntAhb9TBdI8VuZCfl2K+7Ji/E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5852.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OXVnNEMxNjlhclNyVHhLRWFsK0o5MEVkTjlsN1g1S2lTQnp3N0hwVVR6RDhY?=
 =?utf-8?B?dnV4VW9qaFdHM1BTa1U1NUJ1NkxBeExCeVhTMWRYNU02MysvaUZ4V2hpM0VC?=
 =?utf-8?B?aTEyditTNE12NUJzcWZNb2IxYmErUnlTVHVkMXZvQUp6QUJCbzAxblhBMlZ2?=
 =?utf-8?B?c0QyejhQOXVpbkpRZ0puMXRxMi9tZlR5SVBwZzFCVzZsVXZXa0c2c3llOURo?=
 =?utf-8?B?bFp5L1FwZ2dpY2pieGpndUxwQUxkdlpZT1lPdVU5Q3BiaWtRZmJ1Q2V0TlRt?=
 =?utf-8?B?aUtjbFZWYnZwVy8xZnB4QWtvRG5wdi9LZ3JtcytqdXlGbVM0ZjYzODljcUs4?=
 =?utf-8?B?aHloQ0dlUER2UzJWa0VHZzdWTzdFVmttb0dtRXdsTmEwRGljZWw2SG1wUWhp?=
 =?utf-8?B?MkFPRndnYzA3S2UvYmR5dzRYaWY4dGRkZWRBYXIyVWp1UTAxbGtxcWFFYU1v?=
 =?utf-8?B?U1RRVXNPWjQvMmpDdFptYlRoOGh0N0JGUXFrR25xSUNFb0NtL2RkRVdDNEFw?=
 =?utf-8?B?ZmlQeFFVV2lMbUw2YzBWNGlReHVtZ0xQcWFqTFRWYjhnWWxVMlVEZDduS1ps?=
 =?utf-8?B?U1lvL2FoSXNpNlZxVTlCZDVzb1FwNGtRaVdaa08wZFJqTzZVUmJGMnpJRE1u?=
 =?utf-8?B?RVVzWTQvQ2ZYbWNOMFoxS1J6d3BvdHppYVBBYTNDQ2k4ZXJUeVFUdmJ0MnVs?=
 =?utf-8?B?WjZ3aVRxYUdFTWdlRk01cXAreVJxSytlaFVFaFRvWGdGNmlLTGJnVERweTZ4?=
 =?utf-8?B?bTRjUjF4REJwRlI0MG4vazA5Rmt3WUlnNjNiVlVYaEsxMEJEaFN2aTB3VmZY?=
 =?utf-8?B?OXZUb21BZ2RhVG5Id0E3MnBIV0tNTzNRUHVGZWdOamw1MXArN0tYY1pGV2xW?=
 =?utf-8?B?TWIyUStQVlJxWGErRkhXMHJsV0lLQkpuYnBhTHBMNHVzNlFIRVhkSEhUTkdl?=
 =?utf-8?B?QTBQbDc1R3RtS3J4aktrcWxMVWIrRWRKem5WcVpzMHRlL2hRMWJsQzgzWVRY?=
 =?utf-8?B?cDhGbDBLZWdEWThiL2JZS0RMcUhxY1hpZkV1SkFwcG9lSEhaNmpxQnpaS1Yx?=
 =?utf-8?B?K3RMbkpPclhpa0dHRlpWYlo2dkVxOFIrTjNuQ0dQYjNoS245MkFhSU9yWTdB?=
 =?utf-8?B?YTZoUnhYN1FHbmJCOUplNjY2WUNnZUpHNDcyMTZNQjRKRG9iMXU3S3NRTkUw?=
 =?utf-8?B?bCttWWVFRXZtK3VoT3JISHhtYzNqdkNiSFNDT0UwMksxay90Wm9XTTZ2Vzlk?=
 =?utf-8?B?d3hGcTNpNEhscmpxdGliQTlmb1drbTNoelVwNjBzZUJsT3gvVElRSHhJUDQx?=
 =?utf-8?B?M3BjZ0tieWR5S2FlZjlUK2lnVzdzazhGaWpRblhDZVpqbW1rOTJrY0ZaMkh6?=
 =?utf-8?B?Sk05eGJtUU1kUmtOTjdJcGhCN2ZxQ0VFVzdHZm9zOUtHTFFLL0ZCd0VoMng4?=
 =?utf-8?B?M21McVhoY0E2SzFabld0WDB0UXN2eVBZbWJYRHYyd3J2RU1sd3JYUGNUL3BY?=
 =?utf-8?B?ZzF4WEF5Z1ZlQmJQYUdZZHFab0dWaDFYU3pBS1FMVzFwZ3R3RnhXdkxtdm9B?=
 =?utf-8?B?NHVPY2Vvdjc3RmJBbmVBZHQ2QllSaTcwYWtXRjR6TFRzbXV1aHN5M0RtT2F2?=
 =?utf-8?B?OGVQalJsdThvanpqdXk4S3dKWWRkalBiMDZsNU1yWlFjRXFoUTVkbldtUndH?=
 =?utf-8?B?cWx6OFkyMXRrd1Y3Q3hUTm9lV0JncTJCRi9peTQyTllZdXNKVGlmKytjbWZJ?=
 =?utf-8?B?MkFBdi9zK0Z2aFMrQ0ZPUytVWjNjZjN0akpqWUFzdkI4WjBxTVFEUFFrTGtN?=
 =?utf-8?B?SmRNbkZXQkw1N1EzL1ZXT2kvQ1p2ZU04VXJSV2xQa3Z5ZDdIMVBUQmlYa0JS?=
 =?utf-8?B?YzUxa2RsQ2xjQmx1aDg3OFNqcG1SNXhjaXdvcHExZERCejFIUXJTRVBFVTVr?=
 =?utf-8?B?MjlFZ2xRc056N2UxYUU0cjhBYnNlRjNtcVJMWXZ6ak1mdDZSZHJzb1hPdzNt?=
 =?utf-8?B?ZE5udnRyRW9wdW8rZkpLd3U4WWxqMFlRN2hUT2NPMnpKMDgvdjFWWHIranU4?=
 =?utf-8?B?cC9vQjJMdW9zVTBxTDF5ajBwc2RmOFlJK1drZnFhLzA5WitRcGJycEpTZzBI?=
 =?utf-8?B?QUl4QTEzS0ZUdnNmRUVtTlNMajF0VEZqRGJNdU1VOUIxSGJUM3dnTDVuYmZt?=
 =?utf-8?B?Ym9vNXJ6QTAyNHdmRDF4VjJrdUV5WVZtckpmZjd1QzVNekVHcnF5czh0NXFM?=
 =?utf-8?B?M0lMRTdmUndVa1NXWGZ1RmhudlN5SERUZW9xN0h1cmxvUHJpT2ZLZzlYNXM1?=
 =?utf-8?Q?BCHhOG4E/3z3voopEy?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37b9e2d8-44a9-4bda-6872-08df54b16fa9
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5852.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:28:37.1872
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d6sF0Etq82ytWBpQrg9ZsW14q7dLC1C6JaHYLzHx/LE6hhmu2kdO9+6DWxzRcM+a7yRVPfeXjCRUESagtxR+oA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7373



On 12/7/26 16:19, Jarkko Sakkinen wrote:
> On Tue, Dec 08, 2026 at 12:13:27AM +0200, Jarkko Sakkinen wrote:
>> On Mon, Dec 07, 2026 at 03:52:06PM -0600, Mario Limonciello wrote:
>>>
>>>
>>> On 12/7/26 15:32, Nasrollah Hilmi wrote:
>>>> Hello,
>>>>
>>>> I am reporting a firmware/driver interaction bug affecting the AMD fTPM
>>>> on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.30) across
>>>> Linux distributions, where every single TPM 2.0 command incurs an
>>>> unconditional ~506-508 ms delay on Linux (adding ~56 seconds to boot and
>>>> ~9 seconds to shutdown), while working normally on Windows.
>>>>
>>>> Hardware / System Info
>>>> ----------------------
>>>> - System Vendor:  HP
>>>> - Product Name:   OMEN Laptop 15-en1xxx
>>>> - Product Family: 103C_5335KV HP OMEN
>>>> - Product SKU:    3B7M9EA#ABE
>>>> - Board Vendor:   HP
>>>> - Board Name:     88D1 (version 75.75)
>>>> - BIOS Vendor:    AMI
>>>> - BIOS Version:   F.30 (10/21/2025)
>>>> - CPU:            AMD Ryzen 7 5800H with Radeon Graphics (family 0x19,
>>>> model 0x50, stepping 0x0)
>>>> - Kernel tested:  7.3.6-11-omarchy (also reproduced across multiple
>>>> other Linux distros/kernels)
>>>> - ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQOEM
>>>> 88D1 00000001 HP 00000000)
>>>> - ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: tpm_crb_acpi)
>>>>
>>>> Symptoms
>>>> --------
>>>> With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors or warnings
>>>> (only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
>>>> Disabling hwrng`).
>>>> However, every single TPM2 command (GetCapability, SelfTest, PCR_Read,
>>>> PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 ms:
>>>>
>>>>     - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 ms/cmd)
>>>>     - IMA boot aggregate (11 cmds):            5.566 s  (~506 ms/cmd)
>>>>     - systemd-pcrmachine + tpm2-setup-early:  20.213 s
>>>>     - systemd-pcrproduct + tpm2-setup:        14.728 s
>>>>     - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 ms/cmd)
>>>>     - systemd-pcrphase (9 cmds):               4.564 s  (~507 ms/cmd)
>>>>     - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 ms/cmd)
>>>>     - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 ms/cmd)
>>>>
>>>> Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot without
>>>> the delay).
>>>>
>>>> Root Cause (Decompiled DSDT)
>>>> ----------------------------
>>>> Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d` reveals
>>>> a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_.TPM_._DSM`
>>>> for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd-f0203c0368d4`
>>>> (`crb_acpi_start_guid`):
>>>>
>>>> 1. At root scope (line 143):
>>>>          Name (FIRT, One)
>>>>
>>>> 2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
>>>>          Method (STRT, 3, Serialized)
>>>>          {
>>>>              If ((FIRT == One))
>>>>              {
>>>>                  Sleep (0xFA)
>>>>                  Sleep (0xFA)
>>>>              }
>>>>
>>>>              OperationRegion (TPMR, SystemMemory, FTPM, 0x1000)
>>>>              Field (TPMR, AnyAcc, NoLock, Preserve)
>>>>              {
>>>>                  Offset (0x04),
>>>>                  FERR,   32,
>>>>                  Offset (0x0C),
>>>>                  BEGN,   32
>>>>              }
>>>>
>>>>              Name (TIMR, Zero)
>>>>              If ((ToInteger (Arg0) != Zero)){}
>>>>              Switch (ToInteger (Arg1))
>>>>              {
>>>>                  Case (Zero)
>>>>                  {
>>>>                      Return (Buffer (One) { 0x03 })
>>>>                  }
>>>>                  Case (One)
>>>>                  {
>>>>                      TIMR = Zero
>>>>                      If ((AMDT == One))
>>>>                      {
>>>>                          While (((BEGN == One) && (TIMR < 0x0200)))
>>>>                          {
>>>>                              If ((BEGN == One))
>>>>                              {
>>>>                                  Sleep (One)
>>>>                                  TIMR++
>>>>                              }
>>>>                          }
>>>>                      }
>>>>                      ...
>>>>                      Return (Zero)
>>>>                  }
>>>>              }
>>>>              Return (One)
>>>>          }
>>>>
>>>> 3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4 resume):
>>>>          Method (SWAK, 1, NotSerialized) { FIRT = Zero; ... }
>>>>          Method (OWAK, 1, Serialized)    { FIRT = One;  ... }
>>>>
>>>> Two firmware bugs combine here:
>>>> - `STRT` sleeps `2 * 250 ms = 500 ms` whenever `FIRT == One`, and NEVER
>>>>     resets `FIRT = Zero`.
>>>> - Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT = Zero`)
>>>>     followed by `WAK_ -> OWAK` (`FIRT = One`), leaving `FIRT` permanently
>>>>     stuck at `One`.
>>>>
>>>> Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
>>>> `crb_do_acpi_start()` on every TPM command when `priv->sm` is
>>>> `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
>>>> `ACPI_TPM2_START_METHOD` (2),
>>>> every TPM2 command hits the unconditional 500 ms sleep (~506-508 ms with
>>>> timer slack).
>>>>
>>>> Note that in the `AMDT == One` path of `STRT`, the ACPI Start method
>>>> does not even trigger command execution: `crb_send()` has already
>>>> written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `STRT` only
>>>> polls `BEGN` waiting for completion—which `tpm_transmit()` already does
>>>> via `crb_status()`.
>>>>
>>>> Verification
>>>> ------------
>>>> Loading an initrd ACPI SSDT override that clears `\FIRT = Zero` at early
>>>> boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates the
>>>> delay:
>>>>
>>>>     Metric                                    Before     After
>>>>     ----------------------------------------  ---------  --------
>>>>     tpm_crb_acpi probe                        2018 ms     ~10 ms
>>>>     IMA boot aggregate (11 cmds)              5566 ms      17 ms
>>>>     systemd-pcrmachine + tpm2-setup-early    20213 ms      83 ms
>>>>     systemd-pcrproduct + tpm2-setup          14728 ms      59 ms
>>>>     systemd-pcrphase-sysinit                  4565 ms      34 ms
>>>>     systemd-pcrlogin@1000                     4064 ms      52 ms
>>>>     24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8 ms (1.91
>>>> ms/cmd avg)
>>>>
>>>> Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 active.
>>>>
>>>> Suggested Kernel Fix
>>>> --------------------
>>>> An initrd ACPI SSDT works as a local workaround, but is blocked when
>>>> UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECURE_BOOT`)
>>>> is enabled.
>>>>
>>>> In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS_VENDOR`
>>>> "HP" and `DMI_BOARD_NAME` "88D1", or more generally checking whether
>>>> skipping `crb_do_acpi_start()` is appropriate on affected AMD fTPM
>>>> platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD`) that
>>>> skips calling `crb_do_acpi_start()` in `crb_send()` — while preserving
>>>> `tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` are not
>>>> unexpectedly enabled — would fix this permanently across all Linux
>>>> distributions and under Secure Boot lockdown.
>>>>
>>>> I am happy to provide full `acpidump` / `TPM2` table dumps,
>>>> `tpm2_getcap properties-fixed` output, or test any proposed kernel patch
>>>> on this hardware.
>>>>
>>>> Best regards,
>>>> Nasrollah Hilmi
>>>>
>>>> TPM2 ACPI table (hex):
>>>>    54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
>>>>    38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
>>>>    00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
>>>>    02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>>>>    00 00 01 00 00 c0 d1 b6 00 00 00 00
>>>>
>>>> tpm2_getcap properties-fixed:
>>>> TPM2_PT_MANUFACTURER:
>>>>     raw: 0x414D4400
>>>> --
>>>> TPM2_PT_VENDOR_STRING_1:
>>>>     raw: 0x414D4400
>>>> --
>>>> TPM2_PT_VENDOR_STRING_2:
>>>>     raw: 0x0
>>>> --
>>>> TPM2_PT_VENDOR_STRING_3:
>>>>     raw: 0x0
>>>> --
>>>> TPM2_PT_VENDOR_STRING_4:
>>>>     raw: 0x0
>>>> --
>>>> TPM2_PT_FIRMWARE_VERSION_1:
>>>>     raw: 0x3005D
>>>> TPM2_PT_FIRMWARE_VERSION_2:
>>>>     raw: 0x20005
>>>
>>> Can you please open up a kernel bugzilla and attach full acpidump.
>>>
>>> Also; please have a try with this debugging patch.  I'm not sure we really
>>> want to do this, but it would be good to confirm your purported root cause.
>>>
>>> Thanks,
>>
>>>  From a974176207c04c060035de1fdc8df34728d705fb Mon Sep 17 00:00:00 2001
>>> From: Mario Limonciello <mario.limonciello@amd.com>
>>> Date: Mon, 7 Dec 2026 15:49:41 -0600
>>> Subject: [PATCH] tpm_crb: Skip the redundant ACPI start method on AMD fTPMs
>>>
>>> For MSFT0101 devices crb_send() already writes CRB_START_INVOKE to
>>> ctrl_start itself, and then additionally evaluates the ACPI start _DSM
>>> when the TPM2 table advertises ACPI_TPM2_START_METHOD. On AMD fTPMs the
>>> firmware's start method does not trigger anything; it at most polls the
>>> same ctrl_start register that tpm_transmit() already polls for
>>> completion.
>>>
>>> Some firmware makes that call expensive. On an HP OMEN 15-en1xxx
>>> (board 88D1, BIOS F.30) the method sleeps 2 x 250ms whenever a global
>>> flag is set, which is never cleared, so every TPM command takes about
>>> 500ms. A boot issues dozens of commands, adding roughly a minute to
>>> boot and several seconds to shutdown. Overriding the table with an
>>> SSDT is not an option with Secure Boot lockdown.
>>>
>>> Other AMD firmware confirms the method is not needed: an Insyde-based
>>> Ryzen 7640U platform reports start method 2 and its start _DSM merely
>>> returns success, while the TPM works with only the direct CRB start.
>>>
>>> Skip the ACPI start on AMD CPUs for MSFT0101 devices that report
>>> ACPI_TPM2_START_METHOD. The decision is made once at probe time and
>>> covers both crb_send() and crb_cancel().
>>>
>>> Reported-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
>>> Cc: Jarkko Sakkinen <jarkko@kernel.org>
>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>>> ---
>>>   drivers/char/tpm/tpm_crb.c | 24 ++++++++++++++++++++++++
>>>   1 file changed, 24 insertions(+)
>>>
>>> diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.c
>>> index 46cd753c0cab3..6cb8dea3a2340 100644
>>> --- a/drivers/char/tpm/tpm_crb.c
>>> +++ b/drivers/char/tpm/tpm_crb.c
>>> @@ -104,6 +104,7 @@ struct crb_priv {
>>>   	u32 __iomem *pluton_reply_addr;
>>>   	u8 ffa_flags;
>>>   	u8 ffa_attributes;
>>> +	bool skip_acpi_start;
>>>   };
>>>   
>>>   struct tpm2_crb_smc {
>>> @@ -395,11 +396,33 @@ static int crb_recv(struct tpm_chip *chip, u8 *buf, size_t count)
>>>   	return expected;
>>>   }
>>>   
>>> +/*
>>> + * On AMD fTPMs (MSFT0101) the CRB start register is always written directly
>>> + * by crb_send(), and the firmware's ACPI start method only polls that same
>>> + * register for completion, which tpm_transmit() does anyway. Some firmware
>>> + * additionally sleeps unconditionally in the method, costing ~500ms per
>>> + * command. Don't call it there.
>>> + */
>>
>> Could be shorter. E.g., even if the last sentence did not exist, we
>> still would get this. Trim this paragraph a bit overall, if by any means
>> possible.
>>
>>> +static bool crb_skip_acpi_start(struct crb_priv *priv)
>>> +{
>>> +#ifdef CONFIG_X86
>>> +	return boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
>>> +	       !strcmp(priv->hid, "MSFT0101") &&
>>> +	       priv->sm == ACPI_TPM2_START_METHOD;
>>> +#else
>>> +	return false;
>>> +#endif
>>> +}
>>> +
>>>   static int crb_do_acpi_start(struct tpm_chip *chip)
>>>   {
>>> +	struct crb_priv *priv = dev_get_drvdata(&chip->dev);
>>>   	union acpi_object *obj;
>>>   	int rc;
>>>   
>>> +	if (priv->skip_acpi_start)
>>> +		return 0;
>>> +
>>>   	obj = acpi_evaluate_dsm(chip->acpi_dev_handle,
>>>   				&crb_acpi_start_guid,
>>>   				CRB_ACPI_START_REVISION_ID,
>>> @@ -872,6 +895,7 @@ static int crb_acpi_probe(struct platform_device *pdev)
>>>   
>>>   	priv->sm = sm;
>>>   	priv->hid = acpi_device_hid(device);
>>> +	priv->skip_acpi_start = crb_skip_acpi_start(priv);
>>>   
>>>   	rc = crb_map_io(dev, priv, buf);
>>>   	if (rc)
>>> -- 
>>> 2.43.0
>>>
>>
>> With a quick skim looks ok'ish. Just pre-approving in the sense that if
>> this turns out to be a resolving fix, then sending this won't completely
>> overturn the implementation.
> 
> Just for heads up: I will not include anything anymore for v7.5-rc1, the
> only exception being very unlikely RCE bug fixes. This is definitely
> post holiday season type of a glitch :-)
> 
> Br, Jarkko

No concerns on my part.  From my perspective this is later 7.5 or even 
7.6 material.

